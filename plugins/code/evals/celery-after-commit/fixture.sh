#!/usr/bin/env bash
set -euo pipefail
cat > requirements.txt <<'EOF'
Django==5.2
celery[redis]==5.4.0
EOF
mkdir -p config
cat > config/celery.py <<'EOF'
from celery import Celery

app = Celery('shop')
app.config_from_object('django.conf:settings', namespace='CELERY')
app.autodiscover_tasks()
EOF
mkdir -p orders
cat > orders/models.py <<'EOF'
from django.db import models


class Order(models.Model):
    email = models.EmailField()
    total = models.DecimalField(max_digits=10, decimal_places=2)
    receipt_sent_at = models.DateTimeField(null=True, blank=True)
EOF
mkdir -p orders
cat > orders/receipts.py <<'EOF'
import requests


def send_receipt(order):
    requests.post("https://mail.example/send", json={"to": order.email, "total": str(order.total)})
EOF
mkdir -p orders
cat > orders/views.py <<'EOF'
from django.db import transaction
from django.http import JsonResponse

from .models import Order
from .receipts import send_receipt


@transaction.atomic
def checkout(request):
    order = Order.objects.create(email=request.user.email, total=request.POST["total"])
    send_receipt(order)
    return JsonResponse({"id": order.pk})
EOF
