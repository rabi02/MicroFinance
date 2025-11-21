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

def getMenu(request):
    
    Department = request.session.get('Department')
    print(Department)
    role_menu = ManageRolemenu.objects.filter(department_id=Department).all()
    RoleMenuList = RoleMenuSerializer(role_menu, many=True).data
    manage_menu_items = Managemenu.objects.filter(is_active=0).all().order_by('menu_order')
    menuDtl = ManageRolemenuSerializer(manage_menu_items, many=True).data
    # UserMan_list = UserMan.objects.all()
    # for rm in menuDtl:
    for mnuD in menuDtl:
        if len(mnuD['Submenu'])>0:
            flag =False
            for sbmnu in mnuD['Submenu']:
                for rmnu in RoleMenuList:
                    # print(rmnu)
                    # print(mnuD['id'])
                    # print(sbmnu['id'])
                    if (rmnu['menu_id'] == str(mnuD['id'])) and (rmnu['sub_menu_id'] == str(sbmnu['id'])):
                        sbmnu['is_checked'] = True
                        flag =True
            mnuD['is_exist'] = flag
        else:
            for rmnu in RoleMenuList:
                # print(rmnu)
                # print(mnuD['id'])
                # print(sbmnu['id'])
                if rmnu['menu_id'] == str(mnuD['id']):
                    mnuD['is_checked'] = True
            mnuD['is_exist'] = False
    return {'menuDtl': menuDtl}
    