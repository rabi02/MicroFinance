from rest_framework import serializers
from .models import *
from rest_framework.exceptions import AuthenticationFailed

import re

class ApplicantDocumentUploadSerializer(serializers.ModelSerializer):
    class Meta:
        model = ApplicantDocumentUpload
        #fields =["username", "email","country","first_name",]
        fields='__all__'
class ManagemenuSerializer(serializers.ModelSerializer):
    class Meta:
        model = Managemenu
        #fields =["username", "email","country","first_name",]
        fields='__all__'
class ManageSubmenuDataSerializer(serializers.ModelSerializer):
    class Meta:
        model = ManageSubmenu
        #fields =["username", "email","country","first_name",]
        fields='__all__'

class ManageRolemenuSerializer(serializers.ModelSerializer):

    """Serializer to represent the UserSubscription model"""
    Submenu = serializers.SerializerMethodField(method_name= 'getSubmenu')

    class Meta:
        model = Managemenu
        fields='__all__'

    def getSubmenu(self, menu_obj):
        mnu = ManageSubmenu.objects.all().filter(menu_id=menu_obj.id).order_by('submenu_order')
        if mnu:
            submenu = ManageSubmenuDataSerializer(mnu, many=True).data
            return(submenu)
        else:
            return []


class ManageSubmenuSerializer(serializers.ModelSerializer):
    Menu = serializers.SerializerMethodField(method_name='get_menu_ids')

    class Meta:
        model = ManageSubmenu
        fields = '__all__'

    def get_menu_ids(self, menu_obj):
        menu_ids = Managemenu.objects.filter(id=menu_obj.menu_id).first()
        if menu_ids:
            return {'menu_name': menu_ids.menu_name,'id':menu_ids.id}
        else:
            return {'menu_name': '','id':''}
        

class ManageDepartmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = DepartmentMan
        #fields =["username", "email","country","first_name",]
        fields='__all__'

class RoleMenuSerializer(serializers.ModelSerializer):
    class Meta:
        model = ManageRolemenu
        #fields =["username", "email","country","first_name",]
        fields='__all__'