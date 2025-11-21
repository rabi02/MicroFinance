from django.shortcuts import render
from django.shortcuts import render,redirect
from django.contrib.auth import authenticate, login, logout, update_session_auth_hash
from django.contrib.auth.decorators import login_required,permission_required
from skote.settings import MEDIA_ROOT, MEDIA_URL
import json
from django.contrib import messages
from django.http import HttpResponse
from pages.forms import UserRegistration, SavePost, UpdateProfile, UpdatePasswords
from pages.models import Post
from cryptography.fernet import Fernet
from django.conf import settings
import base64
import os
from django.http import FileResponse
from django.db.models import F
from .models import User
from django.core.mail import send_mail
from django.db import connection
from django.conf import settings
from django.template import RequestContext
from django.contrib.auth.decorators import user_passes_test
import csv
from django.http import JsonResponse
from django.shortcuts import render, redirect, get_object_or_404
from .models import *
from .forms import *
from .models import subadmin
from .models import User
from django.shortcuts import render
import mysql.connector as sql
from datetime import datetime
from django.core.mail import EmailMessage, send_mail
from skote import settings
import csv
from django.http import HttpResponse
from django.shortcuts import render
from django.template import RequestContext
from django.db import connection
import random
import string
from django.shortcuts import redirect
from django.contrib.auth import authenticate, login
from django.core.mail import send_mail
import random
import string
from django.contrib.auth import authenticate, login
from django.shortcuts import render, redirect, get_object_or_404
from .models import EmailTemplate
from .forms import EmailTemplateForm
from django.shortcuts import render, redirect
from .models import Personaldetails, Employmentdetail, Bankdetail, Existingloandetails, PredictionAI, credit
from django.core.mail import send_mail
from skote import settings
from django.contrib import messages
from datetime import datetime
import numpy as np
import pickle
from django.shortcuts import redirect
from .forms import GroupForm
from django.contrib.auth.models import Group   
from io import BytesIO
from django.http import HttpResponse
from django.template.loader import get_template
# from xhtml2pdf import pisa 
from django.shortcuts import render, redirect
from django.contrib import auth
from django.contrib import messages
from django.shortcuts import render
from .models import Approval1
from django.contrib.auth.models import Group
import csv
from django.http import HttpResponse
from django.shortcuts import render, redirect
from django.utils import timezone
from django.core.mail import send_mail
from django.conf import settings
from urllib.parse import urljoin
from .models import UserMan
import io
from django.shortcuts import render, redirect
from django.db.models import Count
from django.contrib.auth.decorators import login_required, user_passes_test
from django.shortcuts import render
from .models import subadmin
from django.http import HttpResponse 
from django.db.models import Count
from .models import credit
from django.core.exceptions import PermissionDenied
from django.contrib.auth.decorators import user_passes_test
import csv
from django.http import HttpResponse
from django.shortcuts import render, redirect
from .models import UserMan
from django.http import JsonResponse
from django.shortcuts import render, get_object_or_404
from django.http import HttpResponseRedirect
from .models import subadmin, Subadminrights
from .forms import SubadminrightsForm
from rest_framework import serializers
from rest_framework.authtoken.models import Token
from django.contrib.auth import authenticate, login, logout
from rest_framework import serializers
from rest_framework.authtoken.models import Token
from django.contrib.auth import authenticate, login, logout
from django.shortcuts import redirect
import csv
from django.shortcuts import render, redirect
from django.contrib import messages
from django.contrib.auth.decorators import user_passes_test
from .models import UserMan
from django.shortcuts import render, redirect, get_object_or_404
from django.urls import reverse
from django.http import HttpResponse
from django.contrib import messages
from .models import Personaldetails
from django.shortcuts import render, redirect
from .models import Personaldetails, Employmentdetail, Bankdetail, Existingloandetails, PredictionAI, credit
from django.core.mail import send_mail
from django.conf import settings
from django.contrib import messages
from django.shortcuts import render, redirect
from django.contrib.auth.models import User, Group
import random
import string
import datetime
from datetime import datetime
import hashlib
from django.shortcuts import render
from .models import Personaldetails
from django.contrib import messages
from django.contrib.auth import get_user_model
from django.core.mail import send_mail
import random
import string
from django.utils import timezone
from django.core.mail import send_mail
from django.shortcuts import redirect, render
from django.conf import settings 
import model
from django.contrib import messages
from django.contrib.auth import update_session_auth_hash
from django.core.exceptions import MultipleObjectsReturned
from django.shortcuts import render, redirect
from .models import UserManager
import io
from django.db.models import Count
from django.shortcuts import render
from .models import DepartmentMan
from .serializers import *
from .models import *
import os
from django.conf import settings
from django.http import FileResponse
from django.shortcuts import render, redirect
from django.views.decorators.csrf import csrf_exempt
from .models import ApplicantDocumentUpload
from .serializers import ApplicantDocumentUploadSerializer
from django.db.models import Max
from django.db.models import F

# Create your views here.
context = {
    'page_title' : 'File Management System',
}
#login
def login_user(request):
    # logout(request)
    resp = {"status":'failed','msg':''}
    username = ''
    password = ''
    print(request.POST)
    if request.POST:
        username = request.POST['username']
        password = request.POST['password']

        user = authenticate(username=username, password=password)
        if user is not None:
            if user.is_active:
                login(request, user)
                resp['status']='success'
                request.session['Department'] = user.Department
            else:
                resp['msg'] = "Incorrect username or password"
        else:
            resp['msg'] = "Incorrect username or password"
    return HttpResponse(json.dumps(resp),content_type='application/json')

#Logout
def logoutuser(request):
    logout(request)
    return redirect('/')

@login_required
def home(request):
    context['page_title'] = 'Home'
    if request.user.is_superuser:
        posts = Post.objects.all()
    else:
        posts = Post.objects.filter(user = request.user).all()
    context['posts'] = posts
    context['postsLen'] = posts.count()
    print(request.build_absolute_uri())
    return render(request, 'Usermanager.html',context)

@login_required
def dashboard(request):
    context['page_title'] = 'Dashboard'
    return render(request, 'dashboard.html',context)

def new_applicant(request):
    personaldetails = Personaldetails.objects.all().values('id', 'customer_id', 'customer_name', 'customer_phno', 'customer_email')
    return render(request, 'new_applicant.html', {'personaldetails': personaldetails})

def registerUser(request):
    print('id8')
    user = request.user
    if user.is_authenticated:
        return redirect('home-page')
    context['page_title'] = "Register User"
    if request.method == 'POST':
        data = request.POST
        form = UserRegistration(data)
        if form.is_valid():
            user = form.save(commit=False)  # Create user object but don't save it yet
            password = form.cleaned_data.get('password1')
            # MD5 encryption
            encrypted_password = hashlib.md5(password.encode()).hexdigest()
            user.set_password(encrypted_password)  # Set the encrypted password
            user.save()
            username = form.cleaned_data.get('username')
            loginUser = authenticate(username=username, password=password)
            login(request, loginUser)
            return redirect('home-page')
        else:
            context['reg_form'] = form

    return render(request, 'register.html', context)

@login_required
def profile(request):
    print('id7')
    context['page_title'] = 'Profile'
    return render(request, 'profile.html',context)

@login_required
def manage_post(request, pk=None):
    print('id5')
    print(request)
    context['page_title'] = 'Manage Post'
    context['post'] = {}
    if not pk is None:
        post = Post.objects.get(id = pk)
        context['post'] = post
    return render(request,'manage_post.html',context)

@login_required
def save_post(request):
    print('id1')
    resp = {'status':'failed', 'msg':''}
    if request.method == 'POST':
        if not request.POST['id'] == '':
            post = Post.objects.get(id=request.POST['id'])
            form = SavePost(request.POST,request.FILES,instance=post)
        else:
            form = SavePost(request.POST,request.FILES)
        if form.is_valid():
            form.save()
            messages.success(request,'File has been saved successfully.')
            resp['status'] = 'success'
        else:
            for fields in form:
                for error in fields.errors:
                    resp['msg'] += str( error +'<br/>')
            form = SavePost(request.POST,request.FILES)
            
    else:
        resp['msg'] = "No Data sent."
    return HttpResponse(json.dumps(resp),content_type="application/json")

@login_required
def delete_post(request):
    resp = {'status':'failed', 'msg':''}
    if request.method == 'POST':
        try:
            post = Post.objects.get(id = request.POST['id'])
            post.delete()
            resp['status'] = 'success'
            messages.success(request, 'Post has been deleted successfully')
        except:
           resp['msg'] = "Undefined Post ID"
    return HttpResponse(json.dumps(resp),content_type="application/json")

def download_post(request, id):
    resp = {'status':'failed', 'msg':''}
    try:
        post = Post.objects.get(id = request.POST['id'])
        post.download_count += 1
        post.save()
        file_path = post.file.path
        if os.path.exists(file_path):
            with open(file_path, 'rb') as fh:
                response = HttpResponse(fh.read(), content_type="application/octet-stream")
                response['Content-Disposition'] = 'attachment; filename=' + os.path.basename(file_path)
                obj=Post.objects.filter(user=id).update(access=2,download_count=F('download_count')+1)
                obj.save()
                fh.close()
                return response
    except:
        resp['msg'] = "Undefined Post ID"
    return HttpResponse(json.dumps(resp),content_type="application/json")

@login_required
def posts_mgt(request):
    print('id6')
    print(request)
    context['page_title'] = 'Uploads'
    posts = Post.objects.filter(user = request.user).order_by('title', '-date_created').all()
    context['posts'] = posts
    print(context)
    return render(request, 'posts_mgt.html', context)

def shareF(request,id=None):
    # print(str("b'UdhnfelTxqj3q6BbPe7H86sfQnboSBzb0irm2atoFUw='").encode())
    context['page_title'] = 'Shared File'
    if not id is None:
        key = settings.ID_ENCRYPTION_KEY
        fernet = Fernet(key)
        id = base64.urlsafe_b64decode(id)
        id = fernet.decrypt(id).decode()
        post = Post.objects.get(id = id)
        context['post'] = post
        context['page_title'] += str(" - " + post.title)
   
    return render(request, 'share-file.html',context)

@login_required
def update_profile(request):
    context['page_title'] = 'Update Profile'
    user = User.objects.get(id=request.user.id)
    try:
        if request.method == 'POST':
            form = UpdateProfile(request.POST, request.FILES, instance=user)
            if form.is_valid():
                form.save()
                messages.success(request, "Profile has been updated")
                return redirect("profile")
        else:
            form = UpdateProfile(instance=user)
        context['form'] = form
        return render(request, 'manage_profile.html', context)
    except MultipleObjectsReturned:

        messages.error(request, "Multiple user records found. Please contact the system administrator.")
        return redirect("profile")  # Redirect to the appropriate page

@login_required
def update_password(request):
    print('id4',id)
    context['page_title'] = "Update Password"
    if request.method == 'POST':
        form = UpdatePasswords(user = request.user, data= request.POST)
        if form.is_valid():
            form.save()
            messages.success(request,"Your Account Password has been updated successfully")
            update_session_auth_hash(request, form.user)
            return redirect("profile")
        else:
            context['form'] = form
    else:
        form = UpdatePasswords(request.POST)
        context['form'] = form
    return render(request,'update_password.html',context)

employee_name=''
phone_number=''
emergency_contact=''
email=''
department=''
datesignup=''
Status=''

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.view_subadmin'))
def Subadmin(request):
    subadmin_list = subadmin.objects.all()
    context_dict = {'subadmin_list': subadmin_list}
    return render(request, "subadmin.html", context_dict)

def upload_file2(request):
    if request.method == 'POST':
        print("Form submitted")
        if 'csv_file' not in request.FILES:
            return JsonResponse({'message': 'No file uploaded'}, status=400)
        csv_file = request.FILES['csv_file']
        if not csv_file.name.endswith('.csv'):
            return JsonResponse({'message': 'File is not a CSV file'}, status=400)
        csv_data = csv.reader(csv_file.read().decode('utf-8').splitlines())
        header = next(csv_data)
        if header != ['Employee_name', 'Phone_number', 'Emergency_contact', 'Email', 'Department']:
            return JsonResponse({'message': 'CSV file has incorrect headers'}, status=400)
        for row in csv_data:
            Subadmin = subadmin(
                Employee_name=row[0],
                Phone_number=row[1],
                Emergency_contact=row[2],
                Email=row[3],
                Department=row[4],
            )
            Subadmin.save()
        return JsonResponse({'message': 'File uploaded successfully'})
    return render(request, 'upload_file2.html')

# admin_group = Group.objects.get(name='Admin')
# staff_group = Group.objects.get(name='staff')
# credit_group = Group.objects.get(name='credit')

def add_user_subadmin(request):
    if request.method == "POST":
        employee_name = request.POST.get("Employee_name")
        phone_number = request.POST.get("Phone_number")
        emergency_contact = request.POST.get("Emergency_contact")
        email = request.POST.get("Email")
        department = request.POST.get("Department")

        # Check if the email already exists in the User table
        if User.objects.filter(email=email).exists():
            messages.warning(request, "Email ID already exists")
            return render(request, "subadmin_form.html")
        
        # Generate a random password
        password = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        
        # Insert the new subadmin into the database using Django ORM
        datesignup = datetime.datetime.now()
        status = 1
        subadmin_instance = subadmin.objects.create(
            datesignup=datesignup,
            Employee_name=employee_name,
            Phone_number=phone_number,
            Emergency_contact=emergency_contact,
            Email=email,
            Department=department,
            Status=status
        )
        
        # Send an email with the temporary password
        subject = "Welcome to GFG- Django Login!!"
        message = f"Hello {employee_name}!!\n\n" \
                  f"Login ID: {email}\n" \
                  f"Password: {password}"
        from_email = settings.EMAIL_HOST_USER
        to_list = [email]
        send_mail(subject, message, from_email, to_list, fail_silently=True)
        
        # Create a new user and set their user type
        user = User.objects.create_user(
            username=email,
            email=email,
            password=password,
            employee_id=subadmin_instance.employee_id,
            Phone_number=phone_number,
            Emergency_contact=emergency_contact,
            Department=department
        )
        
        # admin_group = Group.objects.get(name='Admin')
        # staff_group = Group.objects.get(name='Staff')
        # credit_group = Group.objects.get(name='Credit')
        
        # if department == "Admin":
        #     user.is_staff = True
        #     user.is_superuser = True
        #     user.is_credit = True
        #     user.groups.add(admin_group, staff_group, credit_group)
        # elif department == "Staff":
        #     user.is_staff = True
        #     user.is_superuser = False
        #     user.is_credit = False
        #     user.groups.add(staff_group)
        # elif department == "Credit":
        #     user.is_staff = False
        #     user.is_superuser = False
        #     user.is_credit = True
        #     user.groups.add(credit_group)

        user.save()
        
        return redirect('/subadmin')

    return render(request, "subadmin_form.html")

def pause(request, email):
    try:
        user = User.objects.get(email=email)
        user.is_active = not user.is_active  # Toggle the is_active field
        user.save()
    except User.DoesNotExist:
        pass
     
    return redirect('/subadmin')

def edit_item1(request, id, subadmin, cls):
    subadmin = get_object_or_404(subadmin, id=id)

    if request.method == "POST":
        form = cls(request.POST, instance=subadmin)
        if form.is_valid():
            form.save()
            return redirect('/subadmin')
    else:
        form = cls(instance=subadmin)

        return render(request, 'edit_item1.html', {'form': form})
    
def edit1(request, id):
    return edit_item1(request, id, subadmin, SubAdmForm)

def delete1(request, id):
    template = 'subadmin.html'

    subadmin.objects.filter(id=id).delete()  

    items = subadmin.objects.all()  

    context = {
        'items': items,
    }
    return redirect('/subadmin')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.view_userman'))
def Usermanager(request):
    UserMan_list = UserMan.objects.all()
    context_dict = {'UserMan_list': UserMan_list}
    return render(request, "Usermanager.html", context_dict)

def upload_file1(request):
    if request.method == 'POST':
        print("Form submitted")
        if 'csv_file' not in request.FILES:
            return JsonResponse({'message': 'No file uploaded'}, status=400)
        csv_file = request.FILES['csv_file']
        if not csv_file.name.endswith('.csv'):
            return JsonResponse({'message': 'File is not a CSV file'}, status=400)
        csv_data = csv.reader(csv_file.read().decode('utf-8').splitlines())
        header = next(csv_data)
        if header != ['Employee_name', 'Email', 'Phone_number', 'Department', 'Designation']:
            return JsonResponse({'message': 'CSV file has incorrect headers'}, status=400)
        for row in csv_data:
            userman = UserMan(
                Employee_name=row[0],
                Email=row[1],
                Phone_number=row[2],
                Department=row[3],
                Designation=row[4]
            )
            userman.save()
        return JsonResponse({'message': 'File uploaded successfully'})
    return render(request, 'upload_file1.html')

datesignup=''
employee_name=''
email=''
phone_number=''
department=''
designation=''

User = get_user_model()

def add_user(request):
    departments = DepartmentMan.objects.values_list('id', 'Department')
    designations = Designationmanager.objects.values_list('id', 'Designation')
    context = {
        'departments': departments,
        'designations': designations
    }

    if request.method == "POST":
        employee_name = request.POST.get("Employee_name")
        email = request.POST.get("Email")
        phone_number = request.POST.get("Phone_number")
        department = request.POST.get("Department")
        designation = request.POST.get("Designation")
        
        datesignup = timezone.now()
        password = ''.join(random.choices(string.ascii_letters + string.digits, k=8))

        if User.objects.filter(email=email).exists():
            messages.warning(request, "Email ID already exists")
            return render(request, "form.html", context)
        
        user1 = UserMan.objects.create(
            datesignup=datesignup,
            Employee_name=employee_name,
            Email=email,
            Phone_number=phone_number,
            Department=DepartmentMan.objects.get(id=department).Department,
            Designation=Designationmanager.objects.get(id=designation).Designation
        )
        user1.save()
    
        subject = "Welcome to GFG- Django Login!!"
        message = "Hello " + employee_name + "!! \n\n" + " Login ID: " + email +"\n" + " Password: {}".format(password)
        from_email = settings.EMAIL_HOST_USER
        to_list = [email]
        send_mail(subject, message, from_email, to_list, fail_silently=True)

        user = User.objects.create_user(username=email, email=email, password=password, Phone_number=phone_number,Department=department,Designation=designation)
        user.employee_id = user1.employee_id  # Assign employee_id to the User model
        

        # if department == "Admin":
        #     user.is_staff = True
        #     user.is_superuser = True
        #     user.is_credit = True
        #     user.groups.add(admin_group, staff_group, credit_group)
        # elif department == "staff":
        #     user.is_staff = True
        #     user.is_superuser = False
        #     user.is_credit = False
        #     user.groups.add(staff_group)
        # elif department == "credit":
        #     user.is_staff = False
        #     user.is_superuser = False
        #     user.is_credit = True
        #     user.groups.add(credit_group)

        user.save()
        
        return redirect("Usermanager")
        
    return render(request, "form.html", context)

def edit_item(request, id):
    usermanager = get_object_or_404(UserMan, id=id)

    if request.method == "POST":
        usermanager.Employee_name = request.POST.get('Employee_name')
        usermanager.Email = request.POST.get('Email')
        usermanager.Phone_number = request.POST.get('Phone_number')

        department_id = request.POST.get('Department')
        department = get_object_or_404(DepartmentMan, id=department_id)
        usermanager.Department = department.Department

        designation_id = request.POST.get('Designation')
        designation = get_object_or_404(Designationmanager, id=designation_id)
        usermanager.Designation = designation.Designation

        usermanager.save()
        return redirect('Usermanager')
    else:
        departments = DepartmentMan.objects.all()
        designations = Designationmanager.objects.all()
        return render(request, 'edit_item.html', {'usermanager': usermanager, 'departments': departments, 'designations': designations})
    
def delete(request, id):

    template = 'Usermanager.html'
    UserMan.objects.filter(id=id).delete()

    items = UserMan.objects.all()

    context = {
        'items': items,
    }
    return redirect('Usermanager')

def pauses(request, email):
    try:
        user = User.objects.get(email=email)
        user.is_active = not user.is_active  # Toggle the is_active field
        user.save()
    except User.DoesNotExist:
        pass
     
    return redirect('/Usermanager')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.view_departmentMan'))
def Department(request):
    department_list = UserMan.objects.values('Department').annotate(Employees=Count('id')).distinct()
    context_dict = {'department_list': department_list}

    for department in department_list:
        department_name = department['Department']
        num_employees = department['Employees']
        DepartmentMan.objects.filter(Department=department_name).update(Employees=num_employees)
    
    department_data = DepartmentMan.objects.all()
    context_dict['department_data'] = department_data
    
    return render(request, "Department.html", context_dict)

def get_userman(**kwargs):
    return UserMan.objects.get(**kwargs)

def upload_file_designation(request):
    if request.method == 'POST':
        if 'csv_file' not in request.FILES:
            messages.error(request, 'No file uploaded')
            return redirect('Department')

        csv_file = request.FILES['csv_file']
        if not csv_file.name.endswith('.csv'):
            messages.error(request, 'File is not a CSV file')
            return redirect('Department')

        csv_data = csv.reader(io.StringIO(csv_file.read().decode('utf-8')))
        header = next(csv_data)
        header = [col.strip() for col in header]  # Strip leading/trailing whitespaces

        if header != ['Department', 'Employees']:
            messages.error(request, 'CSV file has incorrect headers')
            return redirect('Department')

        for row in csv_data:
            department = row[0]
            employees = int(row[1])
            print("Department:", department)
            print("Employees:", employees)

            existing_department = DepartmentMan.objects.filter(Department=department).first()

            if existing_department:
                existing_department.Employees += employees
                existing_department.save()
            else:
                DepartmentMan.objects.create(Department=department, Employees=employees)

        messages.success(request, 'File uploaded successfully')
        return redirect('Department')

    return render(request, 'department_list.html')

def edit_department(request, id):
    department_data = get_object_or_404(DepartmentMan, id=id)

    if request.method == "POST":
        form = DepartmentForm(request.POST, instance=department_data)
        if form.is_valid():
            form.save()
            return redirect('Department')
    else:
        form = DepartmentForm(instance=department_data)

    return render(request, 'edit_department.html', {'form': form})

def editdepartment(request, id):
    return edit_department(request, id)

def delete_department(request, id):

    template = 'Department.html'
    DepartmentMan.objects.filter(id=id).delete()

    items = DepartmentMan.objects.all()

    context = {
        'items': items,
    }
    return redirect('Department')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.can_view_add_department'))
def departmentlist(request):
    if request.method == 'POST':
        department = request.POST.get('department_name')

        # Check if the department already exists
        existing_department = DepartmentMan.objects.filter(Department=department).exists()

        if existing_department:
            # Department already exists
            error_message = "Department already exists."
            return render(request, 'department_list.html', {'error_message': error_message})

        # Create a new department
        new_department = DepartmentMan(Department=department)
        new_department.save()

        return redirect('Department')
    else:
        return render(request, 'department_list.html')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.view_designationmanager'))
def designationmaster(request):
    designation_list = UserMan.objects.values('Designation').annotate(Employees=Count('id')).distinct()
    context_dict = {'designation_list': designation_list}

    for designation in designation_list:
        designation_name = designation['Designation']
        num_employees = designation['Employees']
        Designationmanager.objects.update_or_create(Designation=designation_name, defaults={'Employees': num_employees})
    
    designation_data = Designationmanager.objects.all()
    context_dict['designation_data'] = designation_data
    
    return render(request, "designationmaster.html", context_dict)

def get_userman(**kwargs):
    return UserMan.objects.get(**kwargs)

def add_user_designation(request):
    if request.method == 'POST':
        designation = request.POST.get('designation_name')

        # Check if the department already exists
        existing_designation = Designationmanager.objects.filter(Designation=designation).exists()

        if existing_designation:
            # Department already exists
            error_message = "Designation already exists."
            return render(request, 'add_designation.html', {'error_message': error_message})

        # Create a new department
        new_desination = Designationmanager(Designation=designation)
        new_desination.save()

        return redirect('designationmaster')
    else:
        return render(request, 'add_designation.html')

def delete_designation(request, id):

    template = 'designationmaster.html'
    Designationmanager.objects.filter(id=id).delete()

    items = Designationmanager.objects.all()

    context = {
        'items': items,
    }
    return redirect('designationmaster')

def edit_designation(request, id):
    designation_data = get_object_or_404(Designationmanager, id=id)

    if request.method == "POST":
        form = DesignationForm(request.POST, instance=designation_data)
        if form.is_valid():
            form.save()
            return redirect('designationmaster')
    else:
        form = DesignationForm(instance=designation_data)

    return render(request, 'edit_designation.html', {'form': form})

def editdesignation(request, id):
    return edit_designation(request, id)

filename = 'model/final_model1.pkl'
model = pickle.load(open(filename, 'rb'))

def applicant_details(request):
    if request.method == 'POST':
        customer_panno = request.POST.get('customer_panno')
        # if Personaldetails.objects.filter(customer_panno=customer_panno).exists():
        #     Isnew_applicant = 0
        # else:
        #     Isnew_applicant = 1

        personaldetails = Personaldetails(
            customer_id = request.POST.get('customer_id'),
            customer_loan_id = request.POST.get('customer_loan_id'),
            customer_name = request.POST.get('customer_name'),
            customer_gender = request.POST.get('customer_gender'),
            customer_maritalstatus = request.POST.get('customer_maritalstatus'),
            customer_education = request.POST.get('customer_education'),
            customer_panno = request.POST.get('customer_panno'),
            customer_city = request.POST.get('customer_city'),
            customer_state = request.POST.get('customer_state'),
            customer_dob = request.POST.get('customer_dob'),
            customer_address = request.POST.get('customer_address'),
            customer_residentialtype = request.POST.get('customer_residentialtype'),
            customer_phno = request.POST.get('customer_phno'),
            customer_email = request.POST.get('customer_email'),
            customer_image = request.FILES.get('customer_image'),
            customer_dos = datetime.now().strftime('%Y-%m-%d %H:%M:%S'),
            # isnew_applicant = Isnew_applicant

        )
        
        personaldetails.save()


        employmentdetail = Employmentdetail(
            customer=personaldetails,
            employment_type=request.POST.get('employment_type'),
            monthly_salary=request.POST.get('monthly_salary'),
            company_type=request.POST.get('company_type'),
            industry=request.POST.get('industry'),
            desigination=request.POST.get('desigination'),
            company_name=request.POST.get('company_name'),
            company_address=request.POST.get('company_address'),
            company_landmark=request.POST.get('company_landmark'),
            company_city=request.POST.get('company_city'),
            company_state=request.POST.get('company_state'),
            company_pincode=request.POST.get('company_pincode'),
            company_country=request.POST.get('company_country'),
            company_tel=request.POST.get('company_tel'),
            company_email=request.POST.get('company_email'),
            coapplicant_income=request.POST.get('coapplicant_income'),
            cibil_score = request.POST.get('cibil_score'),
            preferred_email=request.POST.get('preferred_email'),
            Aadhar_Document=request.FILES.get('document'),
            Pan_Document=request.FILES.get('document1'),
            Passport_Document=request.FILES.get('document2'),
            Bank_statement_Document=request.FILES.get('document3')
        
        )
        employmentdetail.save()

        bankdetail = Bankdetail(
            customer=personaldetails,
            loan_type=request.POST.get('loan_type'),
            loan_amt=request.POST.get('loan_amt'),
            loan_tenure=request.POST.get('loan_tenure'),
            bank_name=request.POST.get('bank_name')
        )
        bankdetail.save()

        existingloan_bankname = request.POST.get('existingloan_bankname')
        if not existingloan_bankname:
            existingloan_bankname = None

        existingloan_type = request.POST.get('existingloan_type')
        if not existingloan_type:
            existingloan_type = None

        existingloan_amount = request.POST.get('existingloan_amount')
        if existingloan_amount:
            try:
                existingloan_amount = int(existingloan_amount)
            except ValueError:
                existingloan_amount = 0
        else:
            existingloan_amount = 0

        existingloan_emi = request.POST.get('existingloan_emi')
        if existingloan_emi:
            try:
                existingloan_emi = int(existingloan_emi)
            except ValueError:
                existingloan_emi = 0
        else:
            existingloan_emi = 0

        existingloan_startdate = request.POST.get('existingloan_startdate')
        if not existingloan_startdate:
            existingloan_startdate = "0000-00-00"

        existingloan_accountnumber = request.POST.get('existingloan_accountnumber')

        existingloandetails = Existingloandetails(
            customer=personaldetails,
            existingloan_bankname=existingloan_bankname,
            existingloan_type=existingloan_type,
            existingloan_amount=existingloan_amount,
            existingloan_emi=existingloan_emi,
            existingloan_startdate=existingloan_startdate,
            existingloan_accountnumber=existingloan_accountnumber
        )

        existingloandetails.save()
        
        maritalstatus = request.POST.get('customer_maritalstatus')
        if maritalstatus == 'maried':
            Predictionai_maritalstatus = 1
        else:
            Predictionai_maritalstatus = 0

        education = request.POST.get('customer_education')
        if education == 'graduate':
            Predictionai_education = 1
        else:
            Predictionai_education = 0

        employmenttype = request.POST.get('employment_type')
        print(employmenttype)
        if employmenttype == 'business':
            Predictionai_employmenttype = 1
        else:
            Predictionai_employmenttype = 0

        residentialtype = request.POST.get('customer_residentialtype')
        if residentialtype == 'urban':
            Predictionai_residentialtype = 2
        elif residentialtype == 'sub-urban':
            Predictionai_residentialtype = 1
        else:
            Predictionai_residentialtype = 0

        Predictionai_cibilscore = int(request.POST.get('cibil_score'))

        Predictionai_monthlyincome = request.POST.get('monthly_salary')

        Predictionai_coapplicantincome = request.POST.get('coapplicant_income')

        Predictionai_loanamt = request.POST.get('loan_amt')

        Predictionai_loantenure = request.POST.get('loan_tenure')

        input_data=np.array([[int(Predictionai_maritalstatus),int(Predictionai_education),int(Predictionai_employmenttype),int(Predictionai_monthlyincome),int(Predictionai_coapplicantincome),int(Predictionai_loanamt),int(Predictionai_loantenure),int(Predictionai_cibilscore),int(Predictionai_residentialtype)]])
        print(input_data)
        
        model_predction=model.predict(input_data)
        Predictionai_mlscore = round(model_predction[0]*10,2)
        if Predictionai_mlscore>=7.0:
            Predictionai_label = 'Low'
        elif Predictionai_mlscore<7.0 and Predictionai_mlscore>4.0:
            Predictionai_label = 'Medium'
        else:
            Predictionai_label = 'High'

        predictionai = PredictionAI(
            customer =personaldetails,
            predictionai_panno = request.POST.get('customer_panno'),
            predictionai_maritalstatus = Predictionai_maritalstatus,
            predictionai_education = Predictionai_education,
            predictionai_employmenttype = Predictionai_employmenttype,
            predictionai_monthlyincome = Predictionai_monthlyincome,
            predictionai_coapplicantincome = Predictionai_coapplicantincome,
            predictionai_loanamt = Predictionai_loanamt,
            predictionai_loantenure = Predictionai_loantenure,
            predictionai_cibilscore = Predictionai_cibilscore,
            predictionai_residentialtype = Predictionai_residentialtype,
            predictionai_mlscore = Predictionai_mlscore,
            predictionai_label = Predictionai_label,
            predictionai_datetimecreated = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        )
        predictionai.save()
        
        return redirect('applicant_details')

    return render(request, 'application.html')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.view_personaldetails'))
def new_applicant(request):
    personaldetails = Personaldetails.objects.all()
    return render(request,'new_applicant.html',{'personaldetails':personaldetails})
  
def delete2(request, id):

    template = 'new_applicant.html'

    Personaldetails.objects.filter(id=id).delete()

    items = Personaldetails.objects.all()

    context = {
        'items': items,
    }
    return redirect('/new_applicant')

def new_applicant_email(request,id):
    personaldetails = Personaldetails.objects.get(id=id)
    customer_name = [personaldetails.customer_name]
    print(customer_name[0])
    email_templates = EmailTemplate.objects.filter(mail_type='Welcome kit')
    email_template_values = [template.email_template for template in email_templates]
    subject = "Subject: Welcome to [Company Name] - Here's Your Welcome Kit!"
    message = 'Dear'+' '+ customer_name[0]+','+'\n'+ '\n'.join(email_template_values)  # Join the values into a single string
    from_email = settings.EMAIL_HOST_USER
    to_list = [personaldetails.customer_email]
    send_mail(subject, message, from_email, to_list, fail_silently=True)

    messages.success(request, f"Email sent successfully to {personaldetails.customer_email}")

    return redirect("/new_applicant")

def newapplicants_email(request):
    if request.method == 'POST':
        selected_users = request.POST.getlist('selected_users[]')

        # Get the custom message from the request
        custom_message = request.POST.get('custom_message')

        # Send individual emails to each selected user
        for selected_user in selected_users:
            # Collect the email address and name of the selected user
            usermanager = UserMan.objects.get(Employee_name=selected_user)
            recipient_email = usermanager.Email
            recipient_name = usermanager.Employee_name

            # Retrieve the email template
            email_templates = EmailTemplate.objects.filter(mail_type='User message')
            email_template_values = [template.email_template for template in email_templates]

            # Generate the message with template values and the user's name
            message = 'Dear ' + recipient_name + ',\n\n' + '\n'.join(email_template_values)

            # Append the custom message to the message
            if custom_message:
                message += '\n\n' + custom_message

            # Send the email to the selected user
            send_mail(
                'Subject of the Email',
                message,
                settings.DEFAULT_FROM_EMAIL,  # Use the sender email from settings
                [recipient_email],
                fail_silently=False,
            )

        return redirect('newapplicants_email')  # Redirect to the "new_applicant/" page after sending the emails

    UserMan_list = UserMan.objects.all()
    context_dict = {'UserMan_list': UserMan_list}
    return render(request, "newapplicants_email.html", context_dict)

def newapplicant_details(request, customer_id):
    personaldetails = Personaldetails.objects.get(id=customer_id)
    employmentdetail = Employmentdetail.objects.get(customer_id=customer_id)
    bankdetail = Bankdetail.objects.get(customer_id=customer_id)
    existingloan = Existingloandetails.objects.get(customer_id=customer_id)
    predictionai = PredictionAI.objects.get(customer_id=customer_id)
    upload_document = ApplicantDocumentUpload.objects.filter(customer_id=customer_id).all()
   
    uploadDoc = ApplicantDocumentUploadSerializer(upload_document, many=True).data
    
    if request.method == 'POST':
        document_names = request.POST.getlist('document_name[]')
        upload_files = request.FILES.getlist('Upload_file[]')

        for name, file in zip(document_names, upload_files):
            ApplicantDocumentUpload.objects.create(
                customer_id=customer_id,
                document_name=name,
                document_file=file
            )

        messages.success(request, 'Files uploaded successfully.')

    context = {
        'personaldetails': personaldetails,
        'employmentdetail': employmentdetail,
        'bankdetail': bankdetail,
        'existingloan': existingloan,
        'predictionai': predictionai,
        'uploadDoc': uploadDoc
       
    }
  
    return render(request, 'newapplicant.html', context)

def download_document(request, customer_id):
    document = ApplicantDocumentUpload.objects.get(id=customer_id)

    # Open the document file and read its content
    with document.document_file.open('rb') as file:
        file_content = file.read()

    # Set the appropriate content type for the file
    content_type = 'application/pdf'  # Adjust according to the file type

    # Create an HTTP response with the file content and content type
    response = HttpResponse(file_content, content_type=content_type)
    response['Content-Disposition'] = f'attachment; filename="{document.document_file.name}"'

    return response

def UpdateImage(request, customer_id):
    if request.method == 'POST':
        personal_details = Personaldetails.objects.get(id=customer_id)
        uploaded_file = request.FILES.get('customer_image')
        if personal_details.customer_image != uploaded_file:
            personal_details.customer_image = uploaded_file
            personal_details.save()
            messages.success(request, 'Image uploaded successfully.')
        return redirect('newapplicant_details', customer_id=customer_id)
    else:
        return HttpResponse('Invalid request')

def save_applicant_details(request):
    if request.method == 'POST':
        customer_id = request.POST.get('customer_id')

        existing_loan = credit.objects.filter(customer__customer_id=customer_id).exists()

        if existing_loan:
            messages.error(request, "Application already submitted")
        else:
            customer_loan_id = request.POST.get('customer_loan_id')
            customer_name = request.POST.get('customer_name')
            cibil_score = request.POST.get('cibil_score')
            predictionai_mlscore = request.POST.get('predictionai_mlscore')
            customer_panno = request.POST.get('customer_panno')
            customer_email = request.POST.get('customer_email')
            customer_address = request.POST.get('customer_address')
            customer_phno = request.POST.get('customer_phno')
            loan_type = request.POST.get('loan_type')
            loan_amt = request.POST.get('loan_amt')
            loan_tenure = request.POST.get('loan_tenure')
            bank_name = request.POST.get('bank_name')
            existingloan_bankname = request.POST.get('existingloan_bankname')
            existingloan_type = request.POST.get('existingloan_type')
            existingloan_amount = request.POST.get('existingloan_amount')
            existingloan_emi = request.POST.get('existingloan_emi')
            existingloan_startdate = request.POST.get('existingloan_startdate')
            existingloan_accountnumber = request.POST.get('existingloan_accountnumber')

            personaldetails, _ = Personaldetails.objects.get_or_create(customer_id=customer_id)

            new_credit = credit.objects.create(
                customer=personaldetails,
                customer_loan_id=customer_loan_id,
                customer_name=customer_name,
                cibil_score=cibil_score,
                predictionai_mlscore=predictionai_mlscore,
                customer_panno=customer_panno,
                customer_email=customer_email,
                customer_address=customer_address,
                customer_phno=customer_phno,
                loan_type=loan_type,
                loan_amt=loan_amt,
                loan_tenure=loan_tenure,
                bank_name=bank_name,
                existingloan_bankname=existingloan_bankname,
                existingloan_type=existingloan_type,
                existingloan_amount=existingloan_amount,
                existingloan_emi=existingloan_emi,
                existingloan_startdate=existingloan_startdate,
                existingloan_accountnumber=existingloan_accountnumber
            )

            new_credit.save()

            payment_entrymaster, created = PaymentMaster.objects.get_or_create(
                customer=personaldetails,
                customer_loan_id=customer_loan_id,
                customer_name=customer_name,
                customer_panno=customer_panno.strip(),
                customer_email=customer_email,
                customer_address=customer_address,
                customer_phno=customer_phno,
                defaults={
                    'emi': request.POST.get('emi-select'),
                    'monthly_emi': request.POST.get('emi-amount')
                }
            )

            if created:
                payment_entrymaster.save()
            else:
                pass

            messages.success(request, "Application form submitted to credit manager")

        # Redirect to a success page
        return redirect('new_applicant')

    # If the request method is not POST, render the form page
    else:
        return render(request, 'newapplicant_details.html')

# @user_passes_test(lambda u: u.groups.filter(name='credit').exists() and u.has_perm('pages.view_Credit'))
def creditmanager_viewapplicantdetails(request, customer_id):
    personaldetails = Personaldetails.objects.get(id=customer_id)
    employmentdetail = Employmentdetail.objects.get(customer_id=customer_id)
    credits = credit.objects.get(customer_id=customer_id)
    predictionai = PredictionAI.objects.get(customer_id=customer_id)
    upload_document = ApplicantDocumentUpload.objects.filter(customer_id=customer_id).all()
   
    uploadDoc = ApplicantDocumentUploadSerializer(upload_document, many=True).data

    context = {
        'personaldetails': personaldetails,
        'employmentdetail': employmentdetail,
        'credits' : credits,
        'predictionai': predictionai,
        'uploadFile': uploadDoc
    }
  
    return render(request, 'creditmanagerapplicantview.html', {'context':context})

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='credit').exists() and u.has_perm('pages.can_view_credit_manager_page'))
def creditmanager_view(request):
    credits = credit.objects.all() 
    return render(request, 'creditmanager_view.html', {'credits': credits})

def creditmanager_view_email(request, id):
    personaldetails = Personaldetails.objects.get(id=id)
    customer_name = [personaldetails.customer_name]
    print(customer_name[0])
    email_templates = EmailTemplate.objects.filter(mail_type='Loan Processed')
    email_template_values = [template.email_template for template in email_templates]
    subject = "Subject: Loan Application Processing Update"
    message = 'Dear'+' '+ customer_name[0]+','+'\n'+ '\n'.join(email_template_values)  # Join the values into a single string
    from_email = settings.EMAIL_HOST_USER
    to_list = [personaldetails.customer_email]
    send_mail(subject, message, from_email, to_list, fail_silently=True)
    
    messages.success(request, f"Email sent successfully to {personaldetails.customer_email}")

    return redirect("/creditmanager_view")

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.can_view_businesslogic_page'))
def business_manager(request):
    return render(request,"Business_logic.html")

@login_required
def Eligibility(request):
    context['page_title'] = 'Eligibility'
    return render(request, 'Eligibility.html',context)

@login_required
def taxprocessingfee(request):
    context['page_title'] = 'taxprocessingfee'
    return render(request, 'taxprocessingfee.html',context)  

@login_required
def Defaultlimit(request):
    context['page_title'] = 'Defaultlimit'
    return render(request, 'Defaultlimit.html',context)    

@login_required
def paymentslab(request):
    if request.method == 'POST':
        form = PaymentSlabForm(request.POST)
        if form.is_valid():
            form.save()
            return redirect('paymentslab')
    else:
        form = PaymentSlabForm()

    payment_slabs = PaymentSlab.objects.all()

    context = {
        'form': form,
        'payment_slabs': payment_slabs,
    }

    return render(request, 'paymentslab.html', context)

def edit_item4(request, id):
    payment_slabs = get_object_or_404(PaymentSlab, id=id)

    if request.method == "POST":
        form = PaymentSlabForm(request.POST, instance=payment_slabs)
        if form.is_valid():
            form.save()
            return redirect('paymentslab')
    else:
        form = PaymentSlabForm(instance=payment_slabs)

    return render(request, 'edit_item4.html', {'form': form})

def edit4(request, id):
    return edit_item4(request, id)

def loan(request, page, customer_id):
    if request.method == 'POST':

        existing_loan = Approval1.objects.filter(customer_id=customer_id).exists()

        if existing_loan:
            messages.error(request, "Application already submitted")
        
        else:
            if page == 'approve':
                loan_obj = Approval1(
                    customer_id=customer_id,  # Assign the customer_id to customer field
                    credit_info1=1 if request.POST.get('credit-checkbox1') == "on" else 0,
                    billing_info1=1 if request.POST.get('billing-checkbox1') == "on" else 0,
                    billing_info2=1 if request.POST.get('billing-checkbox2') == "on" else 0,
                    billing_info3=1 if request.POST.get('billing-checkbox3') == "on" else 0,
                    billing_info4=1 if request.POST.get('billing-checkbox4') == "on" else 0,
                    billing_info5=1 if request.POST.get('billing-checkbox5') == "on" else 0,
                    final_approved_amount=request.POST.get('final-amount'),
                    emi=request.POST.get('emi-select'),
                    total_amount_to_pay=request.POST.get('total-amount'),
                    monthly_emi=request.POST.get('emi-amount'),
                    loan_status=request.POST.get('loan-status'),
                    add_notes=request.POST.get('approval-reason'),
                 
                )
                loan_obj.save()

                paymentmaster, created = PaymentMaster.objects.get_or_create(
                    customer_id=customer_id,
                    defaults={
                        'emi': request.POST.get('emi-select'),
                        'monthly_emi': request.POST.get('emi-amount'), 
                        'datesignup' : request.POST.get('datesignup'),                 
                    }
                )
                if not created:
                    paymentmaster.emi = request.POST.get('emi-select')
                    paymentmaster.monthly_emi = request.POST.get('emi-amount')
                
                    paymentmaster.save()

                messages.success(request, "Loan is Approved")
            elif page == 'decline':
                loan_obj = Approval1(
                    customer_id=customer_id,  # Assign the customer_id to customer field
                    credit_info1=1 if request.POST.get('credit-checkbox1') == "on" else 0,
                    billing_info1=1 if request.POST.get('billing-checkbox1') == "on" else 0,
                    billing_info2=1 if request.POST.get('billing-checkbox2') == "on" else 0,
                    billing_info3=1 if request.POST.get('billing-checkbox3') == "on" else 0,
                    billing_info4=1 if request.POST.get('billing-checkbox4') == "on" else 0,
                    billing_info5=1 if request.POST.get('billing-checkbox5') == "on" else 0,
                    loan_status=request.POST.get('loan-status'),
                    add_notes=request.POST.get('decline-reason')
                )
                loan_obj.save()
                messages.success(request, "Loan is Declined")

        # Redirect to the appropriate page after processing the form submission
        if page == 'approve':
            return redirect('approve_loan', customer_id=customer_id)
        elif page == 'decline':
            return redirect('decline_loan', customer_id=customer_id)

    # Render the form page
    if page == 'approve':
        return render(request, 'approval.html', {'customer_id': customer_id})
    elif page == 'decline':
        return render(request, 'decline.html', {'customer_id': customer_id})

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.can_view_emailtemplate_page'))
def email_template_page(request):
    emailtemplate_list = EmailTemplate.objects.all().order_by('-id')
    context = {
        'emailtemplate_list': emailtemplate_list,
    }
    return render(request, 'email_template.html', context)

def email_template_form(request):
    if request.method == 'POST':
        form = EmailTemplateForm(request.POST)
        if form.is_valid():
            form.save()
            return redirect('email_template_page') 
    else:
        form = EmailTemplateForm()
        print(request.POST)
    return render(request, 'email_template_form.html', {'form': form})

def edit_emailtemplate(request, id, EmailTemplate, cls):
    email_template = get_object_or_404(EmailTemplate, id=id)

    if request.method == "POST":
        form = cls(request.POST, instance=email_template)
        if form.is_valid():
            form.save()
            return redirect('email_template_page')
    else:
        form = cls(instance=email_template)

        return render(request, 'edit_item2.html', {'form': form})
    
def editemailtemplate(request, id):
    return edit_emailtemplate(request, id, EmailTemplate, EmailTemplateForm)

def delete_emailtemplate(request, id):

    template = 'email_template_page.html'
    EmailTemplate.objects.filter(id=id).delete()

    items = EmailTemplate.objects.all()

    context = {
        'items': items,
    }
    return redirect('email_template_page')

@login_required
# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.can_view_Loanapplicationstatus_page'))
def loan_application_status(request):
    personaldetails = Personaldetails.objects.all()
    approval1 = Approval1.objects.all()

    contexts = {
        'personaldetails': personaldetails,
        'approval1': approval1,
    }

    return render(request,'loan_application_status.html',{'contexts':contexts})

def loan_applicant_view(request, customer_id):
    personaldetails = Personaldetails.objects.get(id=customer_id)
    employmentdetail = Employmentdetail.objects.get(customer_id=customer_id)
    bankdetail = Bankdetail.objects.get(customer_id=customer_id)
    existingloan = Existingloandetails.objects.get(customer_id=customer_id)
    predictionai = PredictionAI.objects.get(customer_id=customer_id)
    approval1 = Approval1.objects.get(customer_id=customer_id)

    context = {
        'personaldetails': personaldetails,
        'employmentdetail': employmentdetail,
        'bankdetail': bankdetail,
        'existingloan': existingloan,
        'predictionai': predictionai,
        'approval1': approval1
    }

    return render(request, 'loan_applicant_view.html', {'context': context})

def loan_application_status_email(request, id):
    personaldetails = Personaldetails.objects.get(id=id)
    approval1 = Approval1.objects.get(id=id)
    customer_name = personaldetails.customer_name
    loan_status = approval1.loan_status
    if loan_status == "Approved":
        email_templates = EmailTemplate.objects.filter(mail_type='Loan approved')
        email_template_values = [template.email_template for template in email_templates]
        subject = "Subject: Congratulations! Your Loan Application Has Been Approved"
        message = 'Dear'+' '+ customer_name+','+'\n'+ '\n'.join(email_template_values)  # Join the values into a single string
        from_email = settings.EMAIL_HOST_USER
        to_list = [personaldetails.customer_email]
        send_mail(subject, message, from_email, to_list, fail_silently=True)
        success_message = f"Email sent successfully to {personaldetails.customer_email}"
        messages.success(request, success_message)
        return redirect("/loan_application_status")
    else:
        email_templates = EmailTemplate.objects.filter(mail_type='Loan declined')
        email_template_values = [template.email_template for template in email_templates]
        subject = "Subject: Loan Application Update"
        message = 'Dear'+' '+ customer_name+','+'\n'+ '\n'.join(email_template_values)  # Join the values into a single string
        from_email = settings.EMAIL_HOST_USER
        to_list = [personaldetails.customer_email]
        send_mail(subject, message, from_email, to_list, fail_silently=True)
        success_message = f"Email sent successfully to {personaldetails.customer_email}"
        messages.success(request, success_message)
        return redirect("/loan_application_status")


@login_required
# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.can_view_Loandefaulterlist_page'))

def loan_defaulter_list(request):
    personaldetails = Personaldetails.objects.all()
    approval1 = Approval1.objects.exclude(loan_status='Declined')

    contexts = {
        'personaldetails': personaldetails,
        'approval1': approval1,
    }

    return render(request, 'loan_defaulter_list.html', {'contexts': contexts})


def loan_defaulter_email(request, id):
    personaldetail = Personaldetails.objects.get(id=id)
    subject = "Applicantion status"
    message = "Hello applicantion status is"
    from_email = settings.EMAIL_HOST_USER
    to_list = [personaldetail.customer_email]
    send_mail(subject, message, from_email, to_list, fail_silently=True)
    
    messages.success(request, "Email sent successfully")

    return redirect("/loan_defaulter_list")

def loan_defaulter_viewdetails(request,customer_id):
    personaldetails=Personaldetails.objects.get(id=customer_id)
    employmentdetail=Employmentdetail.objects.get(customer_id=customer_id)
    bankdetail=Bankdetail.objects.get(customer_id=customer_id)
    existingloan=Existingloandetails.objects.get(customer_id=customer_id)
    predictionai = PredictionAI.objects.get(customer_id=customer_id)
    approval1 = Approval1.objects.get(customer_id=customer_id)

    context = {
        'personaldetails': personaldetails,
        'employmentdetail': employmentdetail,
        'bankdetail': bankdetail,
        'existingloan': existingloan,
        'predictionai': predictionai,
        'approval1' : approval1
        }

    return render(request, 'loan_defaulter_view.html', {'context':context})


@login_required
# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.can_view_Loanstatus_page'))

def loan_status(request):
    personaldetails = Personaldetails.objects.all()
    approval1 = Approval1.objects.exclude(loan_status='Declined')

    contexts = {
        'personaldetails': personaldetails,
        'approval1': approval1,
    }

    return render(request, 'loan_status.html', {'contexts': contexts})


@login_required
def emi_payment_status(request, customer_id):
    approval1 = Approval1.objects.filter(customer_id=customer_id)
    credits = credit.objects.get(customer_id=customer_id)
    context = {'approval1': approval1, 'credits': credits}
    return render(request, 'emi_payment_status.html', context)

def loan_status_email(request, id):
    personaldetail = Personaldetails.objects.get(id=id)
    subject = "Applicantion status"
    message = "Hello applicantion status is"
    from_email = settings.EMAIL_HOST_USER
    to_list = [personaldetail.customer_email]
    send_mail(subject, message, from_email, to_list, fail_silently=True)
    
    messages.success(request, "Email sent successfully")

    return redirect("/loan_status")


# @user_passes_test(lambda u: u.groups.filter(name='staff').exists() and u.has_perm('pages.can_view_emiprocessingstatus_page'))
def emi_processing_status(request):
    personaldetails = Personaldetails.objects.all()
    approval1 = Approval1.objects.exclude(loan_status='Declined')

    contexts = {
        'personaldetails': personaldetails,
        'approval1': approval1,
    }

    return render(request, 'emi_processing_status.html', {'contexts': contexts})

def emi_processing_status_email(request, id):
    personaldetail = Personaldetails.objects.get(id=id)
    subject = "Applicantion status"
    message = "Hello applicantion status is"
    from_email = settings.EMAIL_HOST_USER
    to_list = [personaldetail.customer_email]
    send_mail(subject, message, from_email, to_list, fail_silently=True)
    
    messages.success(request, "Email sent successfully")

    return redirect("/emi_processing_status")

@login_required
def payment_entry_master(request):
    if request.method == 'POST':
        customer_panno = request.POST.get('customer_panno')
        try:
            customer = PaymentMaster.objects.filter(customer_panno=customer_panno).latest('datesignup')
            
            context = {
                'customer_id': customer.customer_id,
                'customer_name': customer.customer_name,
                'customer_email': customer.customer_email,
                'customer_address': customer.customer_address,
                'customer_loan_id': customer.customer_loan_id,
                'customer_phno': customer.customer_phno,
                'emi': customer.emi,
                'emi_paid_count': customer.emi_paid_count,
                'date_of_receipt': customer.date_of_receipt,
                'emi_due_date': customer.emi_due_date,
                'monthly_emi': customer.monthly_emi,
                'source': customer.source,
                'cheque_no': customer.cheque_no,
                'remittance_bank': customer.remittance_bank,
            }
            return render(request, 'payment_entry_master.html', context)
        except PaymentMaster.DoesNotExist:
            return HttpResponse('<script>alert("Customer not found"); window.location.href="/payment_entry_master/";</script>')
    else:
        return render(request, 'payment_entry_master.html')

@login_required
def doc_template_manager(request):
    return render(request, 'document_template_manager.html')

@user_passes_test(lambda u: u.groups.filter(name='Admin').exists() and u.has_perm('pages.can_view_subadminrights'))
def subadminpermission(request):
    subadmin_lists = subadmin.objects.all()

    return render(request,"subadmin_permission.html", {'subadmin_lists': subadmin_lists})

def subadminrights(request, id):
    subadmin_list = get_object_or_404(subadmin, id=id)
    if request.method == 'POST':
        form = SubadminrightsForm(request.POST)
        if form.is_valid():
            subadmin_rights = form.save(commit=False)
            subadmin_rights.Employee_name = subadmin_list.Employee_name
            subadmin_rights.Email = subadmin_list.Email
            subadmin_rights.Department = subadmin_list.Department
            subadmin_rights.save()
            return HttpResponseRedirect('/subadmin_permission/')
    else:
        form = SubadminrightsForm()
    return render(request, 'subadmin_rights.html', {'subadmin_list': subadmin_list, 'form': form})


@login_required
def notification_manager(request):
    return render(request,'notificationmanager.html')

def group_detail(request, pk):
    group = get_object_or_404(Group, pk=pk)
    return render(request, 'group_detail.html', {'group': group})

def create_group(request):
    if request.method == 'POST':
        form = GroupForm(request.POST)
        if form.is_valid():
            name = form.cleaned_data['name']
            permissions = request.POST.getlist('permissions')
            # Create the new group
            group = Group.objects.create(name=name)
            group.permissions.set(permissions)
            # Redirect to the group detail page or wherever you want to go next
            return redirect('group_detail', pk=group.pk)
    else:
        form = GroupForm()
    permissions = Permission.objects.all()
    return render(request, 'create_group.html', {'form': form, 'permissions': permissions})


@login_required
def manage_menu(request):
    if request.method == 'POST':
        menu_name = request.POST.get('menu_name')
        menu_url = request.POST.get('menu_url')
        menu_order = request.POST.get('menu_order')
        icon = request.POST.get('icon')
        is_active = request.POST.get('is_active')

        # Create a new Managemenu object and save it to the database
        Managemenu.objects.create(
            menu_name=menu_name,
            menu_url=menu_url,
            menu_order=menu_order,
            icon=icon,
            is_active=is_active
        )

        return redirect('manage_menu')

    manage_menu_items = Managemenu.objects.all()

    context = {
        'manage_menu_items': manage_menu_items,
    }

    return render(request, 'manage_menu.html', context)

def edit_managemenu(request, id):
    manage_menu = get_object_or_404(Managemenu, id=id)

    if request.method == "POST":
        form = ManageMenuForm(request.POST, instance=manage_menu)
        if form.is_valid():
            form.save()
            return redirect('manage_menu')
    else:
        form = ManageMenuForm(instance=manage_menu)

    return render(request, 'edit_managemenu.html', {'form': form})

def editmanagemenu(request, id):
    return edit_managemenu(request, id)

def manage_submenu(request):
    if request.method == 'POST':
        form = ManageSubMenuForm(request.POST)
        if form.is_valid():
            menu_id = form.cleaned_data['menu_id']
            submenu_name = form.cleaned_data['submenu_name']
            submenu_url = form.cleaned_data['submenu_url']
            submenu_order = form.cleaned_data['submenu_order']
            is_active = form.cleaned_data['is_active']
            icon = form.cleaned_data['icon']

            submenu = ManageSubmenu.objects.create(
                menu_id=menu_id,
                submenu_name=submenu_name,
                submenu_url=submenu_url,
                submenu_order=submenu_order,
                is_active=is_active,
                icon=icon
            )

            return redirect('manage_submenu')
    else:
        form = ManageSubMenuForm()

    manage_submenu_items = ManageSubmenu.objects.all()
    submenu = ManageSubmenuSerializer(manage_submenu_items, many=True).data   

    manage_menu_items = Managemenu.objects.all()

    context = {
        'form': form,
        'submenu': submenu,
        'manage_menu_items': manage_menu_items
    }

    return render(request, 'manage_submenu.html', context)

def edit_managesubmenu(request, id):
    manage_submenu = get_object_or_404(ManageSubmenu, id=id)

    if request.method == "POST":
        form = ManageSubMenuForm(request.POST, instance=manage_submenu)
        if form.is_valid():
            submenu = form.save(commit=False)
            menu_id = form.cleaned_data['menu_id']
            submenu.menu = Managemenu.objects.get(id=menu_id).menu_name
            submenu.save()
            return redirect('manage_submenu')
    else:
        form = ManageSubMenuForm(instance=manage_submenu)

    return render(request, 'edit_managesubmenu.html', {'form': form})

def editmanagesubmenu(request, id):
    return edit_managesubmenu(request, id)

def SaveRoleMenu(request):
    
    if request.method == 'POST':
        department_id = request.POST.get('department_id')
        print(request.POST)
        print(request.POST.getlist('sub_menu_id[]'))
        print(request.POST['sub_menu_id[]'])
        
        submenu_ids = request.POST.getlist('sub_menu_id[]')
        menuIds = request.POST.getlist('menu_id[]')
        if len(submenu_ids)>0 or len(menuIds)>0:
            ManageRolemenu.objects.filter(department_id=department_id).delete()
        if len(submenu_ids)>0:
            for sub_menu in submenu_ids:
                print(sub_menu);
                sbMenuArr = sub_menu.split(":") 
                role_menu = ManageRolemenu(
                    department_id=department_id,
                    menu_id=sbMenuArr[0],
                    sub_menu_id=sbMenuArr[1],
                )
                role_menu.save()

        if len(menuIds)>0:
            for mnu in menuIds:
                print(sub_menu);
                sbMenuArr = sub_menu.split(":")
                role_menu = ManageRolemenu(
                    department_id=department_id,
                    menu_id=mnu,
                )
                role_menu.save()
    return redirect('manage_role_menu')  # Redirect to the same page after saving the data

def manage_role_menu(request):
    
    
    department_list = DepartmentMan.objects.all() 
    dprtmnt = ManageDepartmentSerializer(department_list, many=True).data
    context = {
        'department_list':department_list,
    }
    if request.method == 'POST':
        print("---")
        Department = request.POST.get('Department')
        role_menu = ManageRolemenu.objects.filter(department_id=Department).all()
        RoleMenuList = RoleMenuSerializer(role_menu, many=True).data
        manage_menu_items = Managemenu.objects.filter(is_active=0).all().order_by('menu_order')
        menuDtl = ManageRolemenuSerializer(manage_menu_items, many=True).data
        # UserMan_list = UserMan.objects.all()
        # for rm in menuDtl:
        for mnuD in menuDtl:
            if len(mnuD['Submenu'])>0:
                for sbmnu in mnuD['Submenu']:
                    for rmnu in RoleMenuList:
                        # print(rmnu)
                        # print(mnuD['id'])
                        # print(sbmnu['id'])
                        if (rmnu['menu_id'] == str(mnuD['id'])) and (rmnu['sub_menu_id'] == str(sbmnu['id'])):
                            sbmnu['is_checked'] = True
            else:
                for rmnu in RoleMenuList:
                    # print(rmnu)
                    # print(mnuD['id'])
                    # print(sbmnu['id'])
                    if rmnu['menu_id'] == str(mnuD['id']):
                        mnuD['is_checked'] = True
        context = {
            'UserMan_list': menuDtl,
            'department_list':department_list,
            'RoleMenuList':RoleMenuList,
            'Department':int(Department)
        }
    return render(request, 'manage_role_menu.html', context)


def systemconfig_page(request):
    return render(request, 'systemconfig_page.html')

@login_required
def upload_notification(request):
    notifications = NotificationManager.objects.all()
    context = {
        'notifications': notifications,
        'server_url': settings.SERVER_URL  # Pass the SERVER_URL to the template context
    }

    if request.method == 'POST':
        ringtone = request.FILES.get('ringtone_file')
        name = request.POST.get('ringtone_name')
        type = request.POST.get('ringtone_type')

        # Generate the ringtone_url
        ringtone_url = request.build_absolute_uri(urljoin(settings.MEDIA_URL, ringtone.name))

        # Save the uploaded file and ringtone_url
        notification = NotificationManager(ringtone_file=ringtone, ringtone_type=type, ringtone_name=name, ringtone_url=ringtone_url)
        notification.save()

        return redirect('upload_notification')

    return render(request, 'upload_notification.html', context)

def delete_notification(request, id):

    template = 'upload_notification.html'
    NotificationManager.objects.filter(id=id).delete()

    items = NotificationManager.objects.all()

    context = {
        'items': items,
    }
    return redirect('upload_notification')

def edit_notification(request, id):
    notification = get_object_or_404(NotificationManager, id=id)

    if request.method == "POST":
        form = NotificationForm(request.POST, request.FILES, instance=notification)
        if form.is_valid():
            form.save()
            return redirect('upload_notification')
    else:
        form = NotificationForm(instance=notification)

    return render(request, 'edit_notification.html', {'form': form})

def editnotification(request, id):
    return edit_notification(request, id)
