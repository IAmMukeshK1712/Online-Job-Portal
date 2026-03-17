<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile Page</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2">
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<div class="continer fluid">
		<div class="row p-4">
			<div class="col-md-4 offset-md-4">
				<div class="card">
					<div class="card-body">
						<div class="text-center">
							<i class="fa fa-user-plus fa-2x" aria-hidden="true"></i>

							<h5>Edit Profile</h5>
						</div>

						<form action="update_profile" method="post">

							<input type="hidden" value="${userobj.id }" name="id">
							<div class="form-group">
								<label>Enter Full Name</label> <input type="text" name="name"
									id="exapleInputEmail" aria-describedly="emailHelp"
									required="required" class="form-control"
									value="${userobj.name }">
							</div>

							<div class="form-group">
								<label>Enter Qualification</label> <input type="text" name="qua"
									id="exapleInputEmail" aria-describedly="emailHelp"
									required="required" class="form-control"
									value="${userobj.qualification }">
							</div>

							<div class="form-group">
								<label>Enter Email</label> <input type="email" name="email"
									id="exapleInputEmail" aria-describedly="emailHelp"
									required="required" class="form-control"
									value="${userobj.email }">
							</div>

							<div class="form-group">
								<label>Enter Password</label> <input type="password" name="ps"
									id="exapleInputEmail" aria-describedly="emailHelp"
									required="required" class="form-control"
									value="${userobj.password }">
							</div>

							<button type="submit"
								class="btn btn-primary badge-pill btn-block">Update</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>