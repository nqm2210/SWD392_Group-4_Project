<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,java.math.BigDecimal,jakarta.servlet.http.HttpServletRequest,hospital.model.DoctorProfile,hospital.model.Department" %>
<%!
private String escStaff(String value){if(value==null)return "";return value.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");}
private String postedValue(HttpServletRequest req,DoctorProfile doctor,String field,String fallback){try{if("POST".equals(req.getMethod())&&Integer.parseInt(req.getParameter("doctorId"))==doctor.doctorId()){String value=req.getParameter(field);if(value!=null)return value;}}catch(Exception ignored){}return fallback==null?"":fallback;}
private String postedStaffValue(HttpServletRequest req,DoctorProfile staff,String field,String fallback){if("POST".equals(req.getMethod())&&"updateStaff".equals(req.getParameter("action"))&&String.valueOf(staff.userId()).equals(req.getParameter("userId"))){String value=req.getParameter(field);if(value!=null)return value;}return fallback==null?"":fallback;}
private String fieldError(Map<?,?> errors,String key){Object error=errors==null?null:errors.get(key);return error==null?"":"<span class=\"field-error\">"+escStaff(error.toString())+"</span>";}
%>
<%
List<DoctorProfile> doctors=(List<DoctorProfile>)request.getAttribute("doctors");
List<DoctorProfile> staffAccounts=(List<DoctorProfile>)request.getAttribute("staffAccounts");
List<Department> departments=(List<Department>)request.getAttribute("departments");
Map<?,?> errors=(Map<?,?>)request.getAttribute("formErrors");
Map<?,?> staffErrors=(Map<?,?>)request.getAttribute("staffFormErrors");
Map<?,?> createDocErrors=(Map<?,?>)request.getAttribute("createDoctorErrors");
Map<?,?> createStaffErrors=(Map<?,?>)request.getAttribute("createStaffErrors");
boolean isCreatingDoc="POST".equals(request.getMethod())&&"createDoctor".equals(request.getParameter("action"));
boolean isCreatingStaff="POST".equals(request.getMethod())&&"createStaff".equals(request.getParameter("action"));
%>
<p class="muted">Quản lý thêm, sửa, xóa và phân quyền tài khoản cho đội ngũ Bác sĩ và Lễ tân trực tiếp trên hệ thống.</p>
<%if(request.getAttribute("savedMessage")!=null){%><div class="notice notice-success" role="status"><%=escStaff(request.getAttribute("savedMessage").toString())%></div><%}%>
<%if(request.getAttribute("formError")!=null){%><div class="notice notice-error" role="alert"><%=escStaff(request.getAttribute("formError").toString())%></div><%}%>
<%if(request.getAttribute("loadError")!=null){%><div class="notice notice-error" role="alert"><%=escStaff(request.getAttribute("loadError").toString())%></div><%}%>

<!-- PHẦN 1: QUẢN LÝ BÁC SĨ -->
<div style="display:flex;justify-content:space-between;align-items:center;margin-top:1.5rem;margin-bottom:0.75rem;">
    <h3 style="margin:0;">Đội ngũ Bác sĩ</h3>
</div>

<details class="doctor-edit form-panel" style="margin-bottom:1.5rem;background:#f8fafc;border:1px solid #cbd5e1;" <%=(createDocErrors!=null||isCreatingDoc)?"open":""%>>
    <summary style="font-weight:700;color:#0369a1;font-size:0.95rem;cursor:pointer;">➕ Thêm Bác sĩ mới vào database</summary>
    <form method="post" action="<%=request.getContextPath()%>/staff" class="staff-edit-form" style="margin-top:1rem;">
        <input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>">
        <input type="hidden" name="action" value="createDoctor">
        <div class="form-grid">
            <div class="form-field"><label for="new-doc-user">Tên đăng nhập (Username) *</label><input id="new-doc-user" name="username" maxlength="50" required placeholder="Ví dụ: doctor.tranvanb" value="<%=isCreatingDoc?escStaff(request.getParameter("username")):""%>"><%=fieldError(createDocErrors,"username")%></div>
            <div class="form-field"><label for="new-doc-pass">Mật khẩu khởi tạo *</label><input id="new-doc-pass" type="password" name="newPassword" maxlength="72" required autocomplete="new-password" placeholder="Tối thiểu 6 ký tự"><%=fieldError(createDocErrors,"newPassword")%></div>
            <div class="form-field"><label for="new-doc-name">Họ và tên *</label><input id="new-doc-name" name="fullName" maxlength="100" required placeholder="Ví dụ: Bác sĩ Trần Văn B" value="<%=isCreatingDoc?escStaff(request.getParameter("fullName")):""%>"><%=fieldError(createDocErrors,"fullName")%></div>
            <div class="form-field"><label for="new-doc-email">Địa chỉ Email *</label><input id="new-doc-email" type="email" name="email" maxlength="100" required placeholder="doctor.tranvanb@hospital.test" value="<%=isCreatingDoc?escStaff(request.getParameter("email")):""%>"><%=fieldError(createDocErrors,"email")%></div>
            <div class="form-field"><label for="new-doc-phone">Số điện thoại *</label><input id="new-doc-phone" name="phone" maxlength="20" required placeholder="0912345678" value="<%=isCreatingDoc?escStaff(request.getParameter("phone")):""%>"><%=fieldError(createDocErrors,"phone")%></div>
            <div class="form-field"><label for="new-doc-dept">Khoa chuyên môn *</label><select id="new-doc-dept" name="departmentId" required><option value="">Chọn khoa</option><%if(departments!=null)for(Department d:departments){%><option value="<%=d.id()%>" <%=(isCreatingDoc&&String.valueOf(d.id()).equals(request.getParameter("departmentId")))?"selected":""%>><%=escStaff(d.name())%></option><%}%></select><%=fieldError(createDocErrors,"departmentId")%></div>
            <div class="form-field"><label for="new-doc-spec">Chuyên khoa *</label><input id="new-doc-spec" name="specialization" maxlength="100" required placeholder="Ví dụ: Nội tim mạch" value="<%=isCreatingDoc?escStaff(request.getParameter("specialization")):""%>"><%=fieldError(createDocErrors,"specialization")%></div>
            <div class="form-field"><label for="new-doc-title">Học hàm / Chức danh</label><input id="new-doc-title" name="academicTitle" maxlength="50" placeholder="BS. CKII, ThS. BS..." value="<%=isCreatingDoc?escStaff(request.getParameter("academicTitle")):"BS."%>"><%=fieldError(createDocErrors,"academicTitle")%></div>
            <div class="form-field"><label for="new-doc-room">Phòng khám *</label><input id="new-doc-room" name="roomNumber" maxlength="20" required placeholder="Ví dụ: P.205" value="<%=isCreatingDoc?escStaff(request.getParameter("roomNumber")):""%>"><%=fieldError(createDocErrors,"roomNumber")%></div>
            <div class="form-field"><label for="new-doc-fee">Phí khám niêm yết (₫) *</label><input id="new-doc-fee" type="text" inputmode="decimal" pattern="(?:0|[1-9][0-9]{0,15})(?:\.[0-9]{1,2})?" maxlength="19" name="fee" required placeholder="Ví dụ: 200000" value="<%=isCreatingDoc?escStaff(request.getParameter("fee")):"200000"%>"><%=fieldError(createDocErrors,"fee")%></div>
            <div class="form-field"><label for="new-doc-status">Trạng thái làm việc</label><select id="new-doc-status" name="status"><option value="Available">Đang nhận khám</option><option value="Unavailable">Tạm ngưng</option></select><%=fieldError(createDocErrors,"status")%></div>
            <label class="checkbox-field" style="margin-top:1.5rem;"><input type="checkbox" name="published" checked> Công khai trên trang chủ ngay</label>
        </div>
        <div style="margin-top:1rem;"><button class="button button-primary" type="submit">Tạo Bác sĩ vào Database</button></div>
    </form>
</details>

<%if(doctors==null||doctors.isEmpty()){%><div class="empty-state"><strong>Chưa có hồ sơ bác sĩ.</strong><p>Hồ sơ bác sĩ sẽ xuất hiện tại đây sau khi được thêm vào database.</p></div><%}else{%>
<div class="doctor-admin-list">
<%for(DoctorProfile doctor:doctors){
    boolean edited="POST".equals(request.getMethod())&&String.valueOf(doctor.doctorId()).equals(request.getParameter("doctorId"));
    Map<?,?> activeErrors=edited?errors:null;
    String username=postedValue(request,doctor,"username",doctor.username());
    String fullName=postedValue(request,doctor,"fullName",doctor.fullName());
    String email=postedValue(request,doctor,"email",doctor.email());
    String phone=postedValue(request,doctor,"phone",doctor.phone());
    String departmentId=postedValue(request,doctor,"departmentId",String.valueOf(doctor.departmentId()));
    String specialization=postedValue(request,doctor,"specialization",doctor.specialization());
    String title=postedValue(request,doctor,"academicTitle",doctor.academicTitle());
    String room=postedValue(request,doctor,"roomNumber",doctor.roomNumber());
    String fee=postedValue(request,doctor,"fee",doctor.consultationFee().toPlainString());
    String status=postedValue(request,doctor,"status",doctor.status());
    boolean published=edited?request.getParameter("published")!=null:doctor.published();
%>
<article class="doctor-admin-card"><div class="doctor-admin-summary"><div><h3><%=escStaff(doctor.academicTitle())%> <%=escStaff(doctor.fullName())%></h3><p><%=escStaff(doctor.specialization())%> · <%=escStaff(doctor.departmentName())%> · Phòng <%=escStaff(doctor.roomNumber())%></p><p class="muted">Tài khoản: <%=escStaff(doctor.username())%> · <%=doctor.published()?"Đang công khai":"Chưa công khai"%></p></div><strong><%=String.format("%,.0f",doctor.consultationFee())%> ₫</strong></div>
<details class="doctor-edit" <%=edited?"open":""%>><summary>Chỉnh sửa / Quản lý hồ sơ</summary>
<form method="post" action="<%=request.getContextPath()%>/staff" class="staff-edit-form">
<input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>"><input type="hidden" name="doctorId" value="<%=doctor.doctorId()%>">
<div class="form-grid"><div class="form-field"><label for="username-doctor-<%=doctor.doctorId()%>">Tên đăng nhập (Username)</label><input id="username-doctor-<%=doctor.doctorId()%>" name="username" maxlength="50" required value="<%=escStaff(username)%>"><%=fieldError(activeErrors,"username")%></div>
<div class="form-field"><label for="password-doctor-<%=doctor.doctorId()%>">Mật khẩu mới (để trống nếu giữ nguyên)</label><input id="password-doctor-<%=doctor.doctorId()%>" type="password" name="newPassword" maxlength="72" autocomplete="new-password" placeholder="Nhập tối thiểu 6 ký tự để đổi mật khẩu"><%=fieldError(activeErrors,"newPassword")%></div>
<div class="form-field"><label for="name-<%=doctor.doctorId()%>">Họ tên</label><input id="name-<%=doctor.doctorId()%>" name="fullName" maxlength="100" required value="<%=escStaff(fullName)%>"><%=fieldError(activeErrors,"fullName")%></div>
<div class="form-field"><label for="email-<%=doctor.doctorId()%>">Email</label><input id="email-<%=doctor.doctorId()%>" type="email" name="email" maxlength="100" required value="<%=escStaff(email)%>"><%=fieldError(activeErrors,"email")%></div>
<div class="form-field"><label for="phone-<%=doctor.doctorId()%>">Số điện thoại</label><input id="phone-<%=doctor.doctorId()%>" name="phone" maxlength="20" required value="<%=escStaff(phone)%>"><%=fieldError(activeErrors,"phone")%></div>
<div class="form-field"><label for="dept-<%=doctor.doctorId()%>">Khoa</label><select id="dept-<%=doctor.doctorId()%>" name="departmentId" required><%for(Department department:departments){%><option value="<%=department.id()%>" <%=String.valueOf(department.id()).equals(departmentId)?"selected":""%>><%=escStaff(department.name())%></option><%}%></select><%=fieldError(activeErrors,"departmentId")%></div>
<div class="form-field"><label for="specialty-<%=doctor.doctorId()%>">Chuyên khoa</label><input id="specialty-<%=doctor.doctorId()%>" name="specialization" maxlength="100" required value="<%=escStaff(specialization)%>"><%=fieldError(activeErrors,"specialization")%></div>
<div class="form-field"><label for="title-<%=doctor.doctorId()%>">Chức danh</label><input id="title-<%=doctor.doctorId()%>" name="academicTitle" maxlength="50" value="<%=escStaff(title)%>"><%=fieldError(activeErrors,"academicTitle")%></div>
<div class="form-field"><label for="room-<%=doctor.doctorId()%>">Phòng khám</label><input id="room-<%=doctor.doctorId()%>" name="roomNumber" maxlength="20" required value="<%=escStaff(room)%>"><%=fieldError(activeErrors,"roomNumber")%></div>
<div class="form-field"><label for="fee-<%=doctor.doctorId()%>">Phí khám (₫)</label><input id="fee-<%=doctor.doctorId()%>" type="text" inputmode="decimal" pattern="(?:0|[1-9][0-9]{0,15})(?:\.[0-9]{1,2})?" maxlength="19" name="fee" required value="<%=escStaff(fee)%>"><%=fieldError(activeErrors,"fee")%></div>
<div class="form-field"><label for="status-<%=doctor.doctorId()%>">Trạng thái</label><select id="status-<%=doctor.doctorId()%>" name="status"><option value="Available" <%="Available".equals(status)?"selected":""%>>Đang nhận khám</option><option value="Unavailable" <%="Unavailable".equals(status)?"selected":""%>>Tạm ngưng</option></select><%=fieldError(activeErrors,"status")%></div>
<label class="checkbox-field"><input type="checkbox" name="published" <%=published?"checked":""%>> Công khai trên trang chủ</label></div>
<div style="display:flex;justify-content:space-between;align-items:center;margin-top:1rem;">
    <button class="button button-primary" type="submit">Lưu hồ sơ</button>
    <button class="button" type="submit" form="del-doc-<%=doctor.doctorId()%>" style="background:#fee2e2;color:#b91c1c;border:1px solid #fca5a5;">Xóa Bác sĩ</button>
</div>
</form>
<form id="del-doc-<%=doctor.doctorId()%>" method="post" action="<%=request.getContextPath()%>/staff" onsubmit="return confirm('Bạn có chắc chắn muốn xóa/vô hiệu hóa bác sĩ <%=escStaff(doctor.fullName())%>?');" style="display:none;">
    <input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>">
    <input type="hidden" name="action" value="deleteDoctor">
    <input type="hidden" name="doctorId" value="<%=doctor.doctorId()%>">
</form>
</details></article>
<%}%></div><%}%>

<!-- PHẦN 2: QUẢN LÝ LỄ TÂN -->
<div style="display:flex;justify-content:space-between;align-items:center;margin-top:2.5rem;margin-bottom:0.75rem;">
    <h3 style="margin:0;">Đội ngũ Lễ tân</h3>
</div>

<details class="doctor-edit form-panel" style="margin-bottom:1.5rem;background:#f8fafc;border:1px solid #cbd5e1;" <%=(createStaffErrors!=null||isCreatingStaff)?"open":""%>>
    <summary style="font-weight:700;color:#0369a1;font-size:0.95rem;cursor:pointer;">➕ Thêm Lễ tân mới vào database</summary>
    <form method="post" action="<%=request.getContextPath()%>/staff" class="staff-edit-form" style="margin-top:1rem;">
        <input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>">
        <input type="hidden" name="action" value="createStaff">
        <div class="form-grid">
            <div class="form-field"><label for="new-staff-user">Tên đăng nhập (Username) *</label><input id="new-staff-user" name="username" maxlength="50" required placeholder="Ví dụ: reception_03" value="<%=isCreatingStaff?escStaff(request.getParameter("username")):""%>"><%=fieldError(createStaffErrors,"username")%></div>
            <div class="form-field"><label for="new-staff-pass">Mật khẩu khởi tạo *</label><input id="new-staff-pass" type="password" name="newPassword" maxlength="72" required autocomplete="new-password" placeholder="Tối thiểu 6 ký tự"><%=fieldError(createStaffErrors,"newPassword")%></div>
            <div class="form-field"><label for="new-staff-name">Họ và tên *</label><input id="new-staff-name" name="fullName" maxlength="100" required placeholder="Ví dụ: Lễ tân Lê Thị C" value="<%=isCreatingStaff?escStaff(request.getParameter("fullName")):""%>"><%=fieldError(createStaffErrors,"fullName")%></div>
            <div class="form-field"><label for="new-staff-email">Địa chỉ Email *</label><input id="new-staff-email" type="email" name="email" maxlength="100" required placeholder="reception03@hospital.test" value="<%=isCreatingStaff?escStaff(request.getParameter("email")):""%>"><%=fieldError(createStaffErrors,"email")%></div>
            <div class="form-field"><label for="new-staff-phone">Số điện thoại *</label><input id="new-staff-phone" name="phone" maxlength="20" required placeholder="0987654321" value="<%=isCreatingStaff?escStaff(request.getParameter("phone")):""%>"><%=fieldError(createStaffErrors,"phone")%></div>
            <div class="form-field"><label for="new-staff-dept">Khu vực phụ trách</label><select id="new-staff-dept" name="departmentId"><option value="">Toàn viện / Quầy tiếp nhận</option><%if(departments!=null)for(Department d:departments){%><option value="<%=d.id()%>" <%=(isCreatingStaff&&String.valueOf(d.id()).equals(request.getParameter("departmentId")))?"selected":""%>><%=escStaff(d.name())%></option><%}%></select><%=fieldError(createStaffErrors,"departmentId")%></div>
            <label class="checkbox-field" style="margin-top:1.5rem;"><input type="checkbox" name="active" checked> Tài khoản kích hoạt ngay (cho phép đăng nhập)</label>
        </div>
        <div style="margin-top:1rem;"><button class="button button-primary" type="submit">Tạo Lễ tân vào Database</button></div>
    </form>
</details>

<%if(staffAccounts==null||staffAccounts.isEmpty()){%><div class="empty-state"><strong>Chưa có tài khoản Lễ tân.</strong><p>Các tài khoản hiện có sẽ xuất hiện tại đây.</p></div><%}else{%>
<div class="doctor-admin-list">
<%for(DoctorProfile staff:staffAccounts){
    boolean editedStaff="POST".equals(request.getMethod())&&"updateStaff".equals(request.getParameter("action"))&&String.valueOf(staff.userId()).equals(request.getParameter("userId"));
    Map<?,?> activeStaffErrors=editedStaff?staffErrors:null;
    String staffUsername=postedStaffValue(request,staff,"username",staff.username());
    String staffName=postedStaffValue(request,staff,"fullName",staff.fullName());
    String staffEmail=postedStaffValue(request,staff,"email",staff.email());
    String staffPhone=postedStaffValue(request,staff,"phone",staff.phone());
    String staffDepartmentId=postedStaffValue(request,staff,"departmentId",String.valueOf(staff.departmentId()));
    boolean active=editedStaff?request.getParameter("active")!=null:staff.published();
%>
<article class="doctor-admin-card"><div class="doctor-admin-summary"><div><h3><%=escStaff(staff.academicTitle())%> · <%=escStaff(staff.fullName())%></h3><p><%=escStaff(staff.departmentName())%></p><p class="muted">Username: <%=escStaff(staff.username())%> · Email: <%=escStaff(staff.email())%> · SĐT: <%=escStaff(staff.phone())%></p></div><strong><%=staff.published()?"Đang hoạt động":"Đã khóa"%></strong></div>
<details class="doctor-edit" <%=editedStaff?"open":""%>><summary>Chỉnh sửa / Quản lý tài khoản</summary>
<form method="post" action="<%=request.getContextPath()%>/staff" class="staff-edit-form">
<input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>"><input type="hidden" name="action" value="updateStaff"><input type="hidden" name="userId" value="<%=staff.userId()%>">
<div class="form-grid"><div class="form-field"><label for="username-staff-<%=staff.userId()%>">Tên đăng nhập (Username)</label><input id="username-staff-<%=staff.userId()%>" name="username" maxlength="50" required value="<%=escStaff(staffUsername)%>"><%=fieldError(activeStaffErrors,"username")%></div>
<div class="form-field"><label for="password-staff-<%=staff.userId()%>">Mật khẩu mới (để trống nếu giữ nguyên)</label><input id="password-staff-<%=staff.userId()%>" type="password" name="newPassword" maxlength="72" autocomplete="new-password" placeholder="Nhập tối thiểu 6 ký tự để đổi mật khẩu"><%=fieldError(activeStaffErrors,"newPassword")%></div>
<div class="form-field"><label for="name-staff-<%=staff.userId()%>">Họ tên</label><input id="name-staff-<%=staff.userId()%>" name="fullName" maxlength="100" required value="<%=escStaff(staffName)%>"><%=fieldError(activeStaffErrors,"fullName")%></div>
<div class="form-field"><label for="email-staff-<%=staff.userId()%>">Email</label><input id="email-staff-<%=staff.userId()%>" type="email" name="email" maxlength="100" required value="<%=escStaff(staffEmail)%>"><%=fieldError(activeStaffErrors,"email")%></div>
<div class="form-field"><label for="phone-staff-<%=staff.userId()%>">Số điện thoại</label><input id="phone-staff-<%=staff.userId()%>" name="phone" maxlength="20" required value="<%=escStaff(staffPhone)%>"><%=fieldError(activeStaffErrors,"phone")%></div>
<div class="form-field"><label for="dept-staff-<%=staff.userId()%>">Khoa</label><select id="dept-staff-<%=staff.userId()%>" name="departmentId"><option value="" <%=staffDepartmentId.isEmpty()||"0".equals(staffDepartmentId)?"selected":""%>>Toàn viện / Quầy tiếp nhận</option><%for(Department department:departments){%><option value="<%=department.id()%>" <%=String.valueOf(department.id()).equals(staffDepartmentId)?"selected":""%>><%=escStaff(department.name())%></option><%}%></select><%=fieldError(activeStaffErrors,"departmentId")%></div>
<label class="checkbox-field"><input type="checkbox" name="active" <%=active?"checked":""%>> Tài khoản đang hoạt động (cho phép đăng nhập)</label></div>
<div style="display:flex;justify-content:space-between;align-items:center;margin-top:1rem;">
    <button class="button button-primary" type="submit">Lưu tài khoản</button>
    <button class="button" type="submit" form="del-staff-<%=staff.userId()%>" style="background:#fee2e2;color:#b91c1c;border:1px solid #fca5a5;">Xóa tài khoản</button>
</div>
</form>
<form id="del-staff-<%=staff.userId()%>" method="post" action="<%=request.getContextPath()%>/staff" onsubmit="return confirm('Bạn có chắc chắn muốn xóa/khóa tài khoản <%=escStaff(staff.fullName())%>?');" style="display:none;">
    <input type="hidden" name="csrfToken" value="<%=escStaff((String)request.getAttribute("csrfToken"))%>">
    <input type="hidden" name="action" value="deleteStaff">
    <input type="hidden" name="userId" value="<%=staff.userId()%>">
</form>
</details></article>
<%}%></div><%}%>
