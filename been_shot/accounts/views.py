from rest_framework import generics, mixins
from rest_framework.permissions import IsAuthenticated

from .serializers import RegisterSerializer, AccountSerializer

class RegisterView(generics.GenericAPIView, mixins.CreateModelMixin):
    serializer_class = RegisterSerializer

    def post(self, request, *args, **kwargs):
        return self.create(request, *args, **kwargs)

class AccountView(generics.RetrieveUpdateAPIView):
    permission_classes = [IsAuthenticated]
    serializer_class = AccountSerializer

    def get_object(self):
        return self.request.user