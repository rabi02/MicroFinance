from django.db import models
from django.contrib.auth.models import AbstractUser
from .manager import UserManager
from django.contrib.auth.base_user import BaseUserManager
from django.contrib.auth.models import AbstractBaseUser, PermissionsMixin
from django.db import models
from django.utils.translation import gettext_lazy as _
from django.contrib.auth.models import Group, Permission
from django.db.models.signals import post_save
from django.dispatch import receiver
from pages.permissions import admin_group,credit_group,staff_group
from django.utils import timezone
from django.urls import reverse
from cryptography.fernet import Fernet
from django.conf import settings
import base64, os
from django.dispatch import receiver
from django.db import models
import datetime
from django.utils import timezone
from django.contrib.auth.models import Group
from django.db.models.signals import post_save
from django.dispatch import receiver

def filepath(request, filename):
    old_filename = filename
    timeNow = datetime.datetime.now().strftime('%Y%m%d%H%M%S')
    filename = "%s%s" % (timeNow, old_filename)
    return os.path.join('NEWFOLDER/', filename)

class User(AbstractBaseUser, PermissionsMixin):
    username = models.CharField(max_length=30, blank=True)
    email = models.EmailField(unique=True)
    first_name = models.CharField(max_length=30, blank=True)
    last_name = models.CharField(max_length=30, blank=True)
    employee_id = models.CharField(max_length=15, null=True, blank=True)
    Phone_number = models.CharField(max_length=15, null=True, blank=True)
    Emergency_contact = models.CharField(max_length=15, null=True, blank=True)
    Department = models.CharField(max_length=15, null=True, blank=True)
    Designation = models.CharField(max_length=15, null=True, blank=True)
    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    is_credit = models.BooleanField(default=False)
    profile_picture = models.ImageField(upload_to=filepath, null=True, blank=True)

    objects = UserManager()

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['username', 'first_name', 'last_name']

    class Meta:
        verbose_name = 'user'
        verbose_name_plural = 'users'

    def __str__(self):
        return self.email

class Managemenu(models.Model):
    menu_name = models.CharField(max_length=251, null=True, blank=True)
    menu_url = models.CharField(max_length=251, null=True, blank=True)
    menu_order = models.CharField(max_length=251, null=True, blank=True)
    is_active = models.BooleanField(default=True)
    icon = models.CharField(max_length=251, null=True, blank=True)

    class Meta:
        db_table = "pages_managemenu"

class ManageSubmenu(models.Model):
    menu_id = models.IntegerField()
    submenu_name = models.CharField(max_length=251, null=True, blank=True)
    submenu_url = models.CharField(max_length=251, null=True, blank=True)
    submenu_order = models.CharField(max_length=251, null=True, blank=True)
    is_active = models.BooleanField(default=True)
    icon = models.CharField(max_length=251, null=True, blank=True)

    class Meta:
        db_table = "pages_managesubmenu"

class ManageRolemenu(models.Model):
    department_id = models.CharField(max_length=251, null=True, blank=True)
    menu_id = models.CharField(max_length=251, null=True, blank=True)
    sub_menu_id = models.CharField(max_length=251, null=True, blank=True)
    created_date = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "pages_managerolemenu"

class Post(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    type = models.CharField(max_length=50)
    description = models.TextField(blank=True, null=True)
    file_path = models.FileField(upload_to='NEWFOLDER/',blank=True, null=True)
    date_created = models.DateTimeField(default=timezone.now)
    date_updated = models.DateTimeField(auto_now=True)
    access = models.IntegerField(default=1)
    download_count = models.IntegerField(default=0)

    def __str__(self):
        return self.user.username + '-' + self.title

    def get_share_url(self):
        fernet = Fernet(settings.ID_ENCRYPTION_KEY)
        value = fernet.encrypt(str(self.pk).encode())
        value = base64.urlsafe_b64encode(value).decode()
        return reverse("share-file-id", kwargs={"id": (value)})

@receiver(models.signals.post_delete, sender=Post)
def auto_delete_file_on_delete(sender, instance, **kwargs):
    if instance.file_path:
        if os.path.isfile(instance.file_path.path):
            os.remove(instance.file_path.path)

@receiver(models.signals.pre_save, sender=Post)
def auto_delete_file_on_change(sender, instance, **kwargs):
    if not instance.pk:
        return False

    try:
        old_file = sender.objects.get(pk=instance.pk).file_path
    except sender.DoesNotExist:
        return False

    new_file = instance.file_path
    if not old_file == new_file:
        if os.path.isfile(old_file.path):
            os.remove(old_file.path)



class usergroup(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    group = models.ForeignKey(Group, on_delete=models.CASCADE)

    def __str__(self):
        return f'{self.user.email} - {self.group.name}'
    
class Personaldetails(models.Model):
    customer_id = models.CharField(max_length=200, null=True, default=None)
    customer_loan_id = models.IntegerField(null=True, default=None)
    customer_name = models.CharField(max_length=200, null=True, default=None)
    customer_gender = models.CharField(max_length=200, null=True, default=None)
    customer_maritalstatus = models.CharField(max_length=200, null=True, default=None)
    customer_education = models.CharField(max_length=200, null=True, default=None)
    customer_panno = models.CharField(max_length=200, null=True, default=None)
    customer_dependentsnumber = models.IntegerField(null=True, default=0)
    customer_city = models.CharField(max_length=200, null=True, default=None)
    customer_state = models.CharField(max_length=200, null=True, default=None)
    customer_dob = models.DateField(max_length=200, null=True, default=None)
    customer_address = models.CharField(max_length=200, null=True, default=None)
    customer_residentialtype = models.CharField(max_length=200, null=True, default=None)
    customer_phno = models.CharField(max_length=255, null=True, default=None)
    customer_email = models.EmailField(max_length=200, null=True, default=None)
    customer_image = models.ImageField(upload_to=filepath, null=True, blank=True)
    customer_dos = models.DateTimeField(max_length=200, null=True, default=None)
    isnew_applicant = models.BooleanField(null=True, default=None)

    class Meta:
        db_table = "applicant_details_personaldetails"

    def save(self, *args, **kwargs):
        if not self.customer_id:
            last_customer = Personaldetails.objects.all().order_by('customer_id').last()
            if last_customer:
                last_customer_id = last_customer.customer_id
                customer_id_int = int(last_customer_id.split('C0')[-1])
                new_customer_id_int = customer_id_int + 1
                new_customer_id = 'C' + '0'*(4-len(str(new_customer_id_int))) + str(new_customer_id_int)
            else:
                new_customer_id = 'C0001'
            self.customer_id = new_customer_id

        if not self.customer_loan_id:
            last_loan = Personaldetails.objects.all().order_by('customer_loan_id').last()
            if last_loan:
                new_loan_id = last_loan.customer_loan_id + 1
            else:
                new_loan_id = 10001  # or any other starting value you prefer
            self.customer_loan_id = new_loan_id

        super(Personaldetails, self).save(*args, **kwargs)

class ApplicantDocumentUpload(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    document_name = models.CharField(max_length=200, null=True, default=None)
    document_file_type = models.CharField(max_length=200, null=True, default=None)
    document_file =  models.FileField(upload_to=filepath,  null=True,blank=True,default=None)
    modified_user_id = models.IntegerField(null=True, blank=True, default=None)
    user_id = models.IntegerField(null=True, blank=True, default=None)
    created_date = models.DateTimeField(default=timezone.now)
    modify_date = models.DateTimeField(default=timezone.now)

    class Meta:
        db_table = 'applicant_document_upload'

class Employmentdetail(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    employment_type = models.CharField(max_length=200, null=True, default=None) 
    monthly_salary = models.IntegerField(null=True, default=None)
    company_type = models.CharField(max_length=200, null=True, default=None)
    industry = models.CharField(max_length=200, null=True, default=None)
    desigination = models.CharField(max_length=200, null=True, default=None)
    company_name = models.CharField(max_length=200, null=True, default=None)
    company_address = models.CharField(max_length=200, null=True, default=None)
    company_landmark = models.CharField(max_length=200, null=True, default=None)
    company_city = models.CharField(max_length=200, null=True, default=None)
    company_state = models.CharField(max_length=200, null=True, default=None)
    company_pincode = models.IntegerField(null=True, default=None)
    company_country = models.CharField(max_length=200, null=True, default=None)
    company_tel = models.CharField(max_length=200, null=True, default=None)
    company_email = models.EmailField(max_length=200, null=True, default=None)
    coapplicant_income= models.IntegerField(null=True, blank=True, default=0)
    cibil_score= models.IntegerField(null=True, default=None)
    preferred_email = models.CharField(max_length=200, null=True, default=None)
    Aadhar_Document = models.FileField(upload_to=filepath, null=True,blank=True,default=None)
    Pan_Document = models.FileField(upload_to=filepath, null=True,blank=True,default=None)
    Passport_Document = models.FileField(upload_to=filepath, null=True,blank=True,default=None)
    Bank_statement_Document = models.FileField(upload_to=filepath, null=True,blank=True,default=None)
    
    isactive = models.BooleanField(null=True, default=None)
    isdelete = models.BooleanField(null=True, default=None)

    class Meta:
        db_table="applicant_details_employmentdetail"

class Bankdetail(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    loan_type = models.CharField(max_length=200, null=True, default=None)
    loan_amt = models.IntegerField(null=True, default=None)
    loan_tenure = models.IntegerField(null=True, default=None)
    bank_name = models.CharField(max_length=200, null=True, default=None)

    class Meta:
        db_table="applicant_details_bankdetail"

class Existingloandetails(models.Model):    
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    existingloan_bankname = models.CharField(max_length=200, null=True, default=None)
    existingloan_type = models.CharField(max_length=200, null=True, default=None)
    existingloan_amount = models.IntegerField(null=True, blank=True, default=0)
    existingloan_emi = models.IntegerField(null=True, blank=True, default=0)
    existingloan_startdate = models.CharField(max_length=200, null=True, blank=True)
    existingloan_accountnumber = models.IntegerField(null=True, default=0)

    class Meta:
        db_table="applicant_details_existingloandetails"

class PredictionAI(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    predictionai_panno = models.CharField(max_length=200,null=True, default=None)
    predictionai_gender = models.IntegerField(null=True, default=None)
    predictionai_maritalstatus = models.IntegerField(null=True, default=None)
    predictionai_dependentsnumber = models.IntegerField(null=True, default=0)
    predictionai_education = models.IntegerField(null=True, default=None)
    predictionai_employmenttype = models.IntegerField(null=True, default=None)
    predictionai_monthlyincome = models.IntegerField(null=True, default=None)
    predictionai_coapplicantincome = models.IntegerField(null=True, default=None)
    predictionai_loanamt = models.IntegerField(null=True, default=None)
    predictionai_loantenure = models.IntegerField(null=True, default=None)
    predictionai_cibilscore = models.IntegerField(null=True, default=None)
    predictionai_residentialtype = models.IntegerField(null=True, default=None)
    predictionai_mlscore = models.IntegerField(null=True, default=None)
    predictionai_label = models.CharField(max_length=200, null=True, default=None)
    predictionai_datetimecreated = models.DateTimeField(null=True, default=None)

    class Meta:
        db_table="applicant_details_predictionai"

class credit(models.Model):   
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    customer_loan_id = models.CharField(max_length=200, null=True, default=None)
    customer_name = models.CharField(max_length=200, null=True, default=None)
    cibil_score = models.IntegerField(null=True, default=None)
    predictionai_mlscore = models.IntegerField(null=True, default=None)
    customer_panno = models.CharField(max_length=200,null=True,default=None)
    customer_address = models.CharField(max_length=200, null=True, default=None)
    customer_phno = models.CharField(max_length=200, null=True, default=None)
    customer_email = models.EmailField(max_length=200, null=True, default=None)
    isnew_applicant = models.BooleanField(null=True, default=None)
    loan_type = models.CharField(max_length=200, null=True, default=None)
    loan_amt = models.IntegerField(null=True, default=None)
    loan_tenure = models.IntegerField(null=True, default=None)
    bank_name = models.CharField(max_length=200, null=True, default=None)
    existingloan_bankname = models.CharField(max_length=200, null=True, default=None)
    existingloan_type = models.CharField(max_length=200, null=True, default=None)
    existingloan_amount = models.IntegerField(null=True, blank=True, default=0)
    existingloan_emi = models.IntegerField(null=True, blank=True, default=0)
    existingloan_startdate = models.CharField(max_length=200, null=True, blank=True)
    existingloan_accountnumber = models.IntegerField(null=True, default=None)
    datesignup = models.DateTimeField(default=timezone.now)
    
    def __str__(self):
        customer_id = self.customer.customer_id
        return str(customer_id) if customer_id is not None else ''

class subadmin(models.Model):
    employee_id = models.CharField(max_length=15, null=True, blank=True)
    Employee_name = models.CharField(max_length=200, null=True)
    Phone_number = models.CharField(max_length=15, null=True, blank=True)
    Emergency_contact = models.CharField(max_length=15, null=True, blank=True)
    Email = models.CharField(max_length=200, null=True)
    Department = models.CharField(max_length=200, null=True)
    datesignup = models.DateTimeField(default=timezone.now)
    Status = models.IntegerField(default=1)
      
    def __str__(self):
        return self.Employee_name

    def save(self, *args, **kwargs):
        if not self.employee_id:
            last_employee = subadmin.objects.order_by('employee_id').last()
            if last_employee:
                last_employee_id = last_employee.employee_id
                if last_employee_id:
                    employee_id_int = int(last_employee_id.split('S')[-1])
                    new_employee_id_int = employee_id_int + 1
                    new_employee_id = 'S' + '0'*(4-len(str(new_employee_id_int))) + str(new_employee_id_int)
                else:
                    new_employee_id = 'S0001'
            else:
                new_employee_id = 'S0001'
            self.employee_id = new_employee_id

        super().save(*args, **kwargs)

class UserMan(models.Model):
    employee_id = models.CharField(max_length=15, null=True, blank=True)
    Employee_name = models.CharField(max_length=200, null=True)
    Email = models.CharField(max_length=200, null=True)
    Phone_number = models.CharField(max_length=15, null=True, blank=True)
    Department = models.CharField(max_length=200, null=True)
    Designation = models.CharField(max_length=200, null=True)
    datesignup = models.DateTimeField(default=timezone.now)
    Status = models.IntegerField(default=0)
    isactive = models.IntegerField(null=True, default=None) 

    def __str__(self):
        return self.Employee_name
    
    def save(self, *args, **kwargs):
        if not self.employee_id:
            last_employee = UserMan.objects.order_by('employee_id').last()
            if last_employee:
                last_employee_id = last_employee.employee_id
                if last_employee_id:
                    employee_id_int = int(last_employee_id.split('E')[-1])
                    new_employee_id_int = employee_id_int + 1
                    new_employee_id = 'E' + '0'*(4-len(str(new_employee_id_int))) + str(new_employee_id_int)
                else:
                    new_employee_id = 'E0001'
            else:
                new_employee_id = 'E0001'
            self.employee_id = new_employee_id

        super().save(*args, **kwargs)

class DepartmentMan(models.Model):
    Department = models.CharField(max_length=200, null=True)
    Employees = models.IntegerField(null=True, default=0) 
    datesignup = models.DateTimeField(default=timezone.now)
    is_active = models.BooleanField(default=True)

    def __str__(self):
        return str(self.Employees or 0)
    
class Designationmanager(models.Model):
    Designation = models.CharField(max_length=200, null=True)
    Employees = models.IntegerField(null=True, default=0)
    datesignup = models.DateTimeField(default=timezone.now)
    is_active = models.BooleanField(default=True)

    def __str__(self):
        return str(self.Employees or 0)

class PaymentSlab(models.Model):
    INCOME_TYPE_CHOICES = [
        ('Business', 'Business'),
        ('Salaried', 'Salaried'),
    ]
    income_type = models.CharField(max_length=200, null=True, default=None, choices=INCOME_TYPE_CHOICES)
    monthly_slab = models.CharField(max_length=200, null=True, default=None)
    max_disbursal_amount = models.CharField(max_length=200, null=True, default=None)

    class Meta:
        db_table = "pages_paymentslab"


class CreditManager(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_credit_manager_page', 'Can view Credit Manager page'),
        ]

class Approval1(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    credit_info1 = models.CharField(max_length=200, null=True, default=None)
    billing_info1 = models.CharField(max_length=200, null=True, default=None)
    billing_info2 = models.CharField(max_length=200, null=True, default=None)
    billing_info3 = models.CharField(max_length=200, null=True, default=None)
    billing_info4 = models.CharField(max_length=200, null=True, default=None)
    billing_info5 = models.CharField(max_length=200, null=True, default=None)
    final_approved_amount = models.DecimalField(max_digits=20, decimal_places=2, null=True, default=None)
    emi = models.IntegerField(null=True, default=1)
    total_amount_to_pay = models.DecimalField(max_digits=20, decimal_places=2, null=True, default=None)
    monthly_emi = models.DecimalField(max_digits=20, decimal_places=2, null=True, default=None)
    loan_status = models.CharField(max_length=200, null=True, default=None)
    add_notes = models.CharField(max_length=200, null=True, default=None)
    emi_start_date = models.DateField(default=timezone.now)
    emi_end_date = models.DateField(default=timezone.now)
    emi_due_date = models.DateField(default=timezone.now)
    date_of_receipt = models.DateField(default=timezone.now)
    pending_status = models.IntegerField(null=True, default=3)
    paid_status = models.IntegerField(null=True, default=1)
    emi_paid_count = models.IntegerField(null=True, default=1)
    status = models.CharField(max_length=200, null=True, default="paid")
    mode = models.CharField(max_length=200, null=True, default="ECS")
    datesignup = models.DateTimeField(default=timezone.now)
    source = models.CharField(max_length=200, null=True, default="Bank transfer")
    cheque_no = models.IntegerField(null=True, default=1122334455)
    remittance_bank = models.CharField(max_length=200, null=True, default="Private Bank")

    class Meta:
        db_table = "pages_approval1"

class PaymentMaster(models.Model):
    customer = models.ForeignKey(Personaldetails, on_delete=models.CASCADE,null=True)
    customer_name = models.CharField(max_length=200, null=True, default=None)
    customer_address = models.CharField(max_length=200, null=True, default=None)
    customer_panno = models.CharField(max_length=200, null=True, default=None)
    customer_phno = models.CharField(max_length=200, null=True, default=None)
    customer_email = models.EmailField(max_length=200, null=True, default=None)
    customer_loan_id = models.IntegerField(null=True, default=None)
    emi = models.IntegerField(null=True, default=1)
    emi_paid_count = models.IntegerField(null=True, default=1)
    date_of_receipt = models.DateField(default=timezone.now)
    emi_due_date = models.DateField(default=timezone.now)
    monthly_emi = models.DecimalField(max_digits=20, decimal_places=2, null=True, default=None)
    source = models.CharField(max_length=200, null=True, default="Bank transfer")
    cheque_no = models.IntegerField(null=True, default=1122334455)
    remittance_bank = models.CharField(max_length=200, null=True, default="Private Bank")
    datesignup = models.DateTimeField(default=timezone.now)

    class Meta:
        db_table = "pages_paymentmaster"

class EmailTemplate(models.Model):
    datesignup = models.DateTimeField(default=timezone.now)
    mail_type = models.CharField(max_length=200, null=True)
    trigger_point = models.CharField(max_length=200, null=True)
    email_template = models.CharField(max_length=11000, null=True, default=None)
    isactive = models.IntegerField(null=True, default=None)

    class Meta:
        db_table="pages_emailtemplate"

class Documenttemplate(models.Model):
    file = models.FileField(upload_to=filepath)
    
class loan_application_status(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_Loanapplicationstatus_page', 'Can view Loanapplicationstatus page'),
        ]

class loan_defaulter_list(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_Loandefaulterlist_page', 'Can view Loandefaulterlist page'),
        ]

class loan_status(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_Loanstatus_page', 'Can view Loanstatus page'),
        ]

class emi_processing_status(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_emiprocessingstatus_page', 'Can view emiprocessingstatus page'),
        ]

class business_logic(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_businesslogic_page', 'Can view businesslogic page'),
        ]

class email_template(models.Model):
    # add fields for CreditManager model here
    ...

    class Meta:
        permissions = [
            ('can_view_emailtemplate_page', 'Can view emailtemplate page'),
        ]


admin_group = Group.objects.get(name='Admin')

staff_group = Group.objects.get(name='staff')

credit_group = Group.objects.get(name='credit')

@receiver(post_save, sender=User)
def assign_groups(sender, instance, created, **kwargs):
    if created:
        if instance.is_superuser:
            instance.groups.add(admin_group, staff_group, credit_group)
        elif instance.is_staff:
            instance.groups.add(staff_group)
        elif instance.is_credit:
            instance.groups.add(credit_group)

class Subadminrights(models.Model):
    datesignup = models.DateTimeField(default=timezone.now)
    Employee_name = models.CharField(max_length=200, null=True)
    Email = models.CharField(max_length=200, null=True)
    Department = models.CharField(max_length=200, null=True)
    all_access = models.BooleanField(default=False)
    all_access_read = models.BooleanField(default=False)
    all_access_write = models.BooleanField(default=False)
    all_access_access = models.BooleanField(default=False)
    access_loan_detail = models.BooleanField(default=False)
    access_loan_detail_read = models.BooleanField(default=False)
    access_loan_detail_write = models.BooleanField(default=False)
    access_loan_detail_access = models.BooleanField(default=False)
    change_business_logic = models.BooleanField(default=False)
    change_business_logic_read = models.BooleanField(default=False)
    change_business_logic_write = models.BooleanField(default=False)
    change_business_logic_access = models.BooleanField(default=False)
    access_cibil = models.BooleanField(default=False)
    access_cibil_read = models.BooleanField(default=False)
    access_cibil_write = models.BooleanField(default=False)
    access_cibil_access = models.BooleanField(default=False)
    loan_status = models.BooleanField(default=False)
    loan_status_read = models.BooleanField(default=False)
    loan_status_write = models.BooleanField(default=False)
    loan_status_access = models.BooleanField(default=False)

    class Meta:
        db_table = "pages_subadminrights"

class NotificationManager(models.Model):
    ringtone_name = models.CharField(max_length=100, blank=True, null=True)
    ringtone_type = models.CharField(max_length=100, blank=True, null=True)
    ringtone_file = models.FileField(upload_to='')
    ringtone_url = models.CharField(max_length=100, blank=True, null=True)
    created_date = models.DateTimeField(auto_now_add=True)
    is_active = models.BooleanField(default=True)
    is_deleted = models.BooleanField(default=False)

    class Meta:
        db_table = 'pages_notificationmanager'

