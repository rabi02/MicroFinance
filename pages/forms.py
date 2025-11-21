from django import forms
from django.contrib.auth.forms import UserCreationForm,PasswordChangeForm, UserChangeForm
from django import forms
from .models import Subadminrights
# from django.contrib.auth.models import User
from .models import Post
from django import forms
from .models import *
from django.utils.text import slugify
import uuid
from django.core.files.base import ContentFile
from django.core.exceptions import ValidationError
from django import forms
from django.contrib.auth.forms import PasswordChangeForm
from .models import DepartmentMan,Designationmanager


class UserRegistration(UserCreationForm):
    email = forms.EmailField(max_length=250,help_text="The email field is required.")
    first_name = forms.CharField(max_length=250,help_text="The First Name field is required.")
    last_name = forms.CharField(max_length=250,help_text="The Last Name field is required.")

    class Meta:
        model = User
        fields = ('email', 'username', 'password1', 'password2', 'first_name', 'last_name')
    

    def clean_email(self):
        email = self.cleaned_data['email']
        try:
            user = User.objects.get(email = email)
        except Exception as e:
            return email
        raise forms.ValidationError(f"The {user.email} mail is already exists/taken")

    def clean_username(self):
        username = self.cleaned_data['username']
        try:
            user = User.objects.get(username = username)
        except Exception as e:
            return username
        raise forms.ValidationError(f"The {user.username} mail is already exists/taken")


class UpdateProfile(UserChangeForm):
    username = forms.CharField(max_length=250, help_text="The Username field is required.")
    email = forms.EmailField(max_length=250, help_text="The Email field is required.")
    first_name = forms.CharField(max_length=250, help_text="The First Name field is required.")
    last_name = forms.CharField(max_length=250, help_text="The Last Name field is required.")
    current_password = forms.CharField(max_length=250)
    profile_picture = forms.ImageField(required=False)
    Phone_number = forms.CharField(max_length=250)
    Emergency_contact = forms.CharField(max_length=250)
    Department = forms.CharField(max_length=250)
    Designation = forms.CharField(max_length=250)

    class Meta:
        model = User
        fields = ('email', 'username', 'first_name', 'last_name', 'Phone_number', 'Emergency_contact', 'Department', 'Designation', 'profile_picture')

    def clean_current_password(self):
        if not self.instance.check_password(self.cleaned_data['current_password']):
            raise forms.ValidationError(f"Password is Incorrect")

    def clean_email(self):
        email = self.cleaned_data['email']
        try:
            user = User.objects.exclude(id=self.instance.id).get(email=email)
        except User.DoesNotExist:
            return email
        raise forms.ValidationError(f"The {user.email} mail is already exists/taken")

    def clean_username(self):
        username = self.cleaned_data['username']
        try:
            user = User.objects.exclude(id=self.instance.id).get(username=username)
        except User.DoesNotExist:
            return username
        raise forms.ValidationError(f"The {user.username} mail is already exists/taken")

    def save(self, commit=True):
        user = super().save(commit=False)
        if self.cleaned_data['profile_picture']:
            image = self.cleaned_data['profile_picture']
            image_name = slugify(user.username + "-" + str(uuid.uuid4()))
            user.profile_picture.save(image_name, ContentFile(image.read()), save=False)

        user.Phone_number = self.cleaned_data['Phone_number']
        user.Emergency_contact = self.cleaned_data['Emergency_contact']
        user.Department = self.cleaned_data['Department']
        user.Designation = self.cleaned_data['Designation']

        if commit:
            user.save()
        return user

class UpdatePasswords(PasswordChangeForm):
    old_password = forms.CharField(widget=forms.PasswordInput(attrs={'class':'form-control form-control-sm rounded-0'}), label="Old Password")
    new_password1 = forms.CharField(widget=forms.PasswordInput(attrs={'class':'form-control form-control-sm rounded-0'}), label="New Password")
    new_password2 = forms.CharField(widget=forms.PasswordInput(attrs={'class':'form-control form-control-sm rounded-0'}), label="Confirm New Password")
    class Meta:
        model = User
        fields = ('old_password','new_password1', 'new_password2')

class SavePost(forms.ModelForm):
    user = forms.IntegerField(help_text = "User Field is required.")
    title = forms.CharField(max_length=250,help_text = "Title Field is required.")
    type = forms.CharField(max_length=50, help_text = "Type Field is required.")
    description = forms.Textarea()


    class Meta:
        model= Post
        fields = ('user','title','type','description','file_path')
    
    def clean_title(self):
        id = self.instance.id if not self.instance == None else 0
        try:
            if id.isnumeric():
                 post = Post.objects.exclude(id = id).get(title = self.cleaned_data['title'])
            else:
                 post = Post.objects.get(title = self.cleaned_data['title'])
        except:
            return self.cleaned_data['title']
        raise forms.ValidationError(f'{post.title} post Already Exists.')

    def clean_user(self):
        user_id = self.cleaned_data['user']
        print("USER: "+ str(user_id))
        try:
            user = User.objects.get(id = user_id)
            return user
        except:
            raise forms.ValidationError("User ID is unrecognize.")

class SubAdmForm(forms.ModelForm):
    class Meta:
        model = subadmin       
        fields = ('Employee_name', 'Phone_number', 'Emergency_contact','Email', 'Department')

class DepartmentForm(forms.ModelForm):
    class Meta:
        model = DepartmentMan       
        fields = ('Department', 'Employees')

class DesignationForm(forms.ModelForm):
    class Meta:
        model = Designationmanager       
        fields = ('Designation', 'Employees')

class EmailTemplateForm(forms.ModelForm):
    class Meta:
        model = EmailTemplate
        fields = ('mail_type', 'trigger_point', 'email_template')

class SubadminrightsForm(forms.ModelForm):
    class Meta:
        model = Subadminrights
        fields = ['all_access', 'all_access_read', 'all_access_write', 'all_access_access',
                  'access_loan_detail', 'access_loan_detail_read', 'access_loan_detail_write', 'access_loan_detail_access',
                  'change_business_logic', 'change_business_logic_read', 'change_business_logic_write','change_business_logic_access',
                  'access_cibil','access_cibil_read','access_cibil_write','access_cibil_access','loan_status','loan_status_read',
                  'loan_status_write','loan_status_access']
        
class GroupForm(forms.Form):
    name = forms.CharField(max_length=50)
    # Add additional fields here if needed

class UploadDocumentForm(forms.Form):
    document_name = forms.CharField(max_length=100)
    document_file = forms.FileField()       
        
class PaymentSlabForm(forms.ModelForm):
    class Meta:
        model = PaymentSlab
        fields = ['income_type', 'monthly_slab', 'max_disbursal_amount']



class ManageMenuForm(forms.ModelForm):
    is_active = forms.BooleanField(
        required=False,  # Since it's a BooleanField, it's not required
        widget=forms.RadioSelect(choices=[(False, 'Active'), (True, 'Inactive')]),
        label='Status'
    )

    class Meta:
        model = Managemenu
        fields = ['menu_name', 'menu_url', 'menu_order', 'icon', 'is_active']
        labels = {
            'is_active': 'Status',
        }

class ManageSubMenuForm(forms.ModelForm):
    is_active = forms.BooleanField(
        required=False,  # Since it's a BooleanField, it's not required
        widget=forms.RadioSelect(choices=[(False, 'Active'), (True, 'Inactive')]),
        label='Status'
    )

    def __init__(self, *args, **kwargs):
        super(ManageSubMenuForm, self).__init__(*args, **kwargs)
        self.fields['menu_id'].queryset = Managemenu.objects.all()
        self.fields['menu_id'].widget = forms.Select(choices=[(menu_id.id, menu_id.menu_name) for menu_id in Managemenu.objects.all()])

    class Meta:
        model = ManageSubmenu
        fields = ['menu_id', 'submenu_name', 'submenu_url', 'submenu_order', 'icon', 'is_active']
        labels = {
            'is_active': 'Status',
        }

class NotificationForm(forms.ModelForm):
    class Meta:
        model = NotificationManager
        fields = ['ringtone_name', 'ringtone_type', 'ringtone_file', 'ringtone_url']

       