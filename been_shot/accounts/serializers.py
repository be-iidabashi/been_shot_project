from django.contrib.auth.password_validation import validate_password
from rest_framework import serializers

from .models import User


class RegisterSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, validators=[validate_password])

    class Meta:
        model = User
        fields = [
            "username",
            "email",
            "password",
        ]

    def validate(self, attrs):
        username = attrs.get("username", "")
        if not username.isalnum():
            # raise serializers.ValidationError(self.default_error_messages)
            raise serializers.ValidationError({"username": "ユーザー名は英数字のみで入力してください。"})

        return attrs

    def create(self, validated_data):
        return User.objects.create_user(**validated_data)

class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = [
            "id",
            "username",
            "icon",
        ]
        read_only_fields = [
            "id",
            "username",
            "icon",
        ]

class AccountSerializer(serializers.ModelSerializer):
    created_post_counts = serializers.SerializerMethodField(read_only=True)
    sent_like_counts = serializers.SerializerMethodField(read_only=True)

    class Meta:
        model = User

        fields = [
            "id",
            "username",
            "email",
            "icon",
            "status_message",
            "created_post_counts",
            "sent_like_counts",
        ]

    def get_created_post_counts(self, obj):
        return obj.created_posts.filter(is_deleted=False).count()

    def get_sent_like_counts(self, obj):
        return obj.sent_likes.filter(post__is_deleted=False).count()