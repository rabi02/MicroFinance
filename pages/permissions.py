
from django.contrib.auth.models import Group, Permission

# create or get the 'admin' group
admin_group, created = Group.objects.get_or_create(name='Admin')

# get the permission objects for the eight permissions

add_add_dept_perm = Permission.objects.get(codename='add_add_department')
change_add_dept_perm = Permission.objects.get(codename='change_add_department')
delete_add_dept_perm = Permission.objects.get(codename='delete_add_department')
view_add_dept_perm = Permission.objects.get(codename='view_add_department')
add_departmentman_perm = Permission.objects.get(codename='add_departmentman')
change_departmentman_perm = Permission.objects.get(codename='change_departmentman')
delete_departmentman_perm = Permission.objects.get(codename='delete_departmentman')
view_departmentman_perm = Permission.objects.get(codename='view_departmentman')
add_add_subadmin_perm = Permission.objects.get(codename='add_subadmin')
change_change_subadmin_perm = Permission.objects.get(codename='change_subadmin')
delete_delete_subadmin_perm = Permission.objects.get(codename='delete_subadmin')
view_view_subadmin_perm = Permission.objects.get(codename='view_subadmin')
add_add_userman_perm = Permission.objects.get(codename='add_userman')
change_change_userman_perm = Permission.objects.get(codename='change_userman')
delete_delete_userman_perm = Permission.objects.get(codename='delete_userman')
view_view_userman_perm = Permission.objects.get(codename='view_userman')
add_add_business_logic_perm = Permission.objects.get(codename='add_business_logic')
change_change_business_logic_perm = Permission.objects.get(codename='change_business_logic')
delete_delete_business_logic_perm = Permission.objects.get(codename='delete_business_logic')
view_view_business_logic_perm = Permission.objects.get(codename='view_business_logic')
view_can_view_businesslogic_page_perm = Permission.objects.get(codename='can_view_businesslogic_page')

# add the permissions to the group
admin_group.permissions.add(add_add_dept_perm,
change_add_dept_perm,
delete_add_dept_perm,
view_add_dept_perm,
add_departmentman_perm,
change_departmentman_perm,
delete_departmentman_perm,
view_departmentman_perm,
add_add_subadmin_perm,
change_change_subadmin_perm,
delete_delete_subadmin_perm,
view_view_subadmin_perm,
add_add_userman_perm,
change_change_userman_perm,
delete_delete_userman_perm,
view_view_userman_perm,
add_add_business_logic_perm,
change_change_business_logic_perm,
delete_delete_business_logic_perm,
view_view_business_logic_perm,
view_can_view_businesslogic_page_perm
)


# create or get the 'staff' group


staff_group, created = Group.objects.get_or_create(name='staff')

# get the permission objects for the eight permissions
add_add_bankdetail = Permission.objects.get(codename='add_bankdetail')
change_change_bankdetail = Permission.objects.get(codename='change_bankdetail')
delete_delete_bankdetail = Permission.objects.get(codename='delete_bankdetail')
view_view_bankdetail = Permission.objects.get(codename='view_bankdetail')
add_add_emailtemplate = Permission.objects.get(codename='add_emailtemplate')
change_change_emailtemplate_perm = Permission.objects.get(codename='change_emailtemplate')
delete_delete_emailtemplate_perm = Permission.objects.get(codename='delete_emailtemplate')
view_view_emailtemplate_perm = Permission.objects.get(codename='view_emailtemplate')
add_add_email_template = Permission.objects.get(codename='add_email_template')
change_change_email_template_perm = Permission.objects.get(codename='change_email_template')
delete_delete_email_template_perm = Permission.objects.get(codename='delete_email_template')
view_view_email_template_perm = Permission.objects.get(codename='view_email_template')
view_can_view_emailtemplate_page_perm = Permission.objects.get(codename='can_view_emailtemplate_page')
add_add_employmentdetail = Permission.objects.get(codename='add_employmentdetail')
change_change_employmentdetail_perm = Permission.objects.get(codename='change_employmentdetail')
delete_delete_employmentdetail_perm = Permission.objects.get(codename='delete_employmentdetail')
view_view_employmentdetail_perm = Permission.objects.get(codename='view_employmentdetail')
add_add_existingloandetails = Permission.objects.get(codename='add_existingloandetails')
change_change_existingloandetails_perm = Permission.objects.get(codename='change_existingloandetails')
delete_delete_existingloandetails_perm = Permission.objects.get(codename='delete_existingloandetails')
view_view_existingloandetails_perm = Permission.objects.get(codename='view_existingloandetails')
view_view_loan_application_status_perm = Permission.objects.get(codename='view_loan_application_status')
# view_can_view_loan_application_status_page_perm = Permission.objects.get(codename='can_view_loan_application_status page')
view_can_view_Loanapplicationstatus_page_perm = Permission.objects.get(codename='can_view_Loanapplicationstatus_page')
add_add_loan_defaulter_list = Permission.objects.get(codename='add_loan_defaulter_list')
change_change_loan_defaulter_list_perm = Permission.objects.get(codename='change_loan_defaulter_list')
delete_delete_loan_defaulter_list_perm = Permission.objects.get(codename='delete_loan_defaulter_list')
view_view_loan_defaulter_list_perm = Permission.objects.get(codename='view_loan_defaulter_list')
# view_can_view_Loandefaulterlist_page_perm = Permission.objects.get(codename='can_view_Loandefaulterlist_page')
add_add_loan_status_list = Permission.objects.get(codename='add_loan_status')
change_change_loan_status_list_perm = Permission.objects.get(codename='change_loan_status')
delete_delete_loan_status_list_perm = Permission.objects.get(codename='delete_loan_status')
view_view_loan_status_list_perm = Permission.objects.get(codename='view_loan_status')
view_can_view_Loanstatus_page_perm = Permission.objects.get(codename='can_view_Loanstatus_page')
add_add_personaldetails_list = Permission.objects.get(codename='add_personaldetails')
change_change_personaldetails_list_perm = Permission.objects.get(codename='change_personaldetails')
delete_delete_personaldetails_list_perm = Permission.objects.get(codename='delete_personaldetails')
view_view_personaldetailslist_perm = Permission.objects.get(codename='view_personaldetails')
add_add_post_list = Permission.objects.get(codename='add_post')
change_change_post_list_perm = Permission.objects.get(codename='change_post')
delete_delete_post_list_perm = Permission.objects.get(codename='delete_post')
view_view_post_perm = Permission.objects.get(codename='view_post')
add_add_predictionai_list = Permission.objects.get(codename='add_predictionai')
change_change_predictionai_list_perm = Permission.objects.get(codename='change_predictionai')
delete_delete_predictionai_list_perm = Permission.objects.get(codename='delete_predictionai')
view_view_predictionai_perm = Permission.objects.get(codename='view_predictionai')



staff_group.permissions.add(
    add_add_bankdetail,
    change_change_bankdetail,
    delete_delete_bankdetail,
    view_view_bankdetail,
    add_add_emailtemplate,
    change_change_emailtemplate_perm,
    delete_delete_emailtemplate_perm,
    view_view_emailtemplate_perm,
    add_add_email_template,
    change_change_email_template_perm,
    delete_delete_email_template_perm,
    view_view_email_template_perm,
    view_can_view_emailtemplate_page_perm,
    add_add_employmentdetail,
    change_change_employmentdetail_perm,
    delete_delete_employmentdetail_perm,
    view_view_employmentdetail_perm,
    add_add_existingloandetails,
    change_change_existingloandetails_perm,
    delete_delete_existingloandetails_perm,
    view_view_existingloandetails_perm,
    view_view_loan_application_status_perm,
    # view_can_view_loan_application_status_page_perm,
    view_can_view_Loanapplicationstatus_page_perm,
    add_add_loan_defaulter_list,
    change_change_loan_defaulter_list_perm,
    delete_delete_loan_defaulter_list_perm,
    view_view_loan_defaulter_list_perm,
    # view_can_view_Loandefaulterlist_page_perm,
    add_add_loan_status_list,
    change_change_loan_status_list_perm,
    delete_delete_loan_status_list_perm,
    view_view_loan_status_list_perm,
    view_can_view_Loanstatus_page_perm,
    add_add_personaldetails_list,
    change_change_personaldetails_list_perm,
    delete_delete_personaldetails_list_perm,
    view_view_personaldetailslist_perm,
    add_add_post_list,
    change_change_post_list_perm,
    delete_delete_post_list_perm,
    view_view_post_perm,
    add_add_predictionai_list,
    change_change_predictionai_list_perm,
    delete_delete_predictionai_list_perm,
    view_view_predictionai_perm
)




credit_group, created = Group.objects.get_or_create(name='credit')

# get the permission objects for the eight permissions
add_add_approval1 = Permission.objects.get(codename='add_approval1')
change_change_approval1 = Permission.objects.get(codename='change_approval1')
delete_delete_approval1 = Permission.objects.get(codename='delete_approval1')
view_view_approval1 = Permission.objects.get(codename='view_approval1')

view_can_view_credit_manager_page_perm = Permission.objects.get(codename='can_view_credit_manager_page')
# add_add_decline = Permission.objects.get(codename='add_decline')
# change_change_decline_perm = Permission.objects.get(codename='change_decline')
# delete_delete_decline_perm = Permission.objects.get(codename='delete_decline')
# view_view_decline_perm = Permission.objects.get(codename='view_decline')

credit_group.permissions.add(
    add_add_approval1,
    change_change_approval1,
    delete_delete_approval1,
    view_view_approval1,
    view_can_view_credit_manager_page_perm,
    # add_add_decline,
    # change_change_decline_perm,
    # delete_delete_decline_perm,
    # view_view_decline_perm,
)






