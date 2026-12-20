<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="ws.casemgt.Ws_client_application"%>
<%@ page import="ws.users.Ws_users"%>
<%@ page import="org.codehaus.jettison.json.*"%>
<%@ page import="com.google.gson.Gson"%>
<%@ page import="com.google.gson.GsonBuilder"%>

<%@ page import="org.codehaus.jettison.json.JSONArray"%>
<%@ page import="org.codehaus.jettison.json.JSONException"%>
<%@ page import="org.codehaus.jettison.json.JSONObject"%>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'recommend_execution_of_certificate_rh'}">
<div class="modal fade modal-blur effect-slide" id="recommend_execution_of_certificate_rh" tabindex="-1"
     aria-labelledby="generateConcurrenceCertificateLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <!-- Header -->
            <div class="modal-header bg-primary text-white border-bottom-0">
                <div class="d-flex align-items-center w-100">
                    <div class="flex-shrink-0">
                        <div class="bg-white bg-opacity-10 px-3 py-2 rounded-circle">
                            <i class="bi bi-file-earmark-check text-primary fs-4"></i>
                        </div>
                    </div>
                    <div class="flex-grow-1 ms-3">
                        <h5 class="modal-title text-white mb-0" id="generateConcurrenceCertificateLabelrh">
                            Generate Certificate
                        </h5>
                        <p class="mb-0 small opacity-75">Create and manage certificates</p>
                    </div>
                    <button type="button" class="btn-close btn-close-white ms-auto" 
                            data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
            </div>

            <!-- Body -->
            <div class="modal-body p-4">
                <div class="certificate-container">
                    <!-- Certificate Summary Section -->
                    <div class="summary-section mb-4">
                        <div class="d-flex align-items-center mb-3">
                            <h6 class="fw-semibold text-primary mb-0">
                                <i class="bi bi-card-text me-2"></i>
                                Certificate Summary
                            </h6>
                            <!-- <span class="ms-auto">
                                <button class="btn btn-sm btn-danger" id="btn_compose_concurrence_certificate_template">
                                    <i class="bi bi-pencil-square me-1"></i>
                                    Compose Template
                                </button>
                            </span> -->
                        </div>
                        
                        <div class="form-floating">
                            <!-- <textarea id="lc_search_report_summary_details_cs" 
                                      name="lc_search_report_summary_details_cs" 
                                      class="form-control" 
                                      required 
                                      style="height: 180px;">${remark_or_comment}</textarea> -->
                            <!-- <label for="lc_search_report_summary_details_cs">
                                <i class="bi bi-chat-left-text me-1"></i>
                                Certificate Summary / Remarks
                            </label> -->
                            <div class="position-relative">
                                <!-- <textarea id="lc_search_report_summary_details" 
                                          name="lc_search_report_summary_details" 
                                          class="form-control" 
                                          required 
                                          rows="7"
                                          style="min-height: 200px; padding: 1.5rem !important;"
                                          placeholder="Enter certificate summary and details...">${remark_or_comment}
                                </textarea> -->
                                <div id="lc_concurrence_certificate_summary_details_rh" data-short-hydrate="recommend_execution_of_certificate_rh-1" data-short-content="true">
                                  ${remark_or_comment}
                                </div>
                                <div class="position-absolute top-0 end-0 p-3 text-muted">
                                    <i class="fas fa-file-signature"></i>
                                </div>
                            </div>
                        </div>
                        <div class="form-text mt-2">
                            <i class="bi bi-info-circle me-1 text-primary"></i>
                            Enter the summary details for the concurrence certificate
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="action-buttons">
                        <!-- Compose Template (commented out but ready to use) -->
                        <!-- 
                        <div class="col-4 mb-3">
                            <button type="button" name="btn_compose_certificate_template" 
                                    id="btn_compose_certificate_template" 
                                    class="btn btn-outline-primary w-100 py-3">
                                <i class="bi bi-file-earmark-plus me-2"></i>
                                <span>Compose Template</span>
                            </button>
                        </div>
                        -->

                        <div class="row g-3">
                            <!-- Save Certificate Button -->
                            <div class="col-md-6">
                                <button type="button" name="lc_btn_save_search_report_cs_rh" 
                                        id="lc_btn_save_search_report_cs_rh" 
                                        class="btn btn-outline-secondary w-100 py-3 save-btn">
                                    <div class="d-flex align-items-center justify-content-center">
                                        <i class="bi bi-cloud-arrow-up fs-5 me-2"></i>
                                        <span>Save Certificate</span>
                                    </div>
                                </button>
                            </div>

                            <!-- Generate Certificate Button -->
                            <div class="col-md-6">
                                <button type="button" name="lc_btn_activate_final_concurrence_certificate_cs_rh" 
                                        id="lc_btn_activate_final_concurrence_certificate_cs_rh" 
                                        class="btn btn-success w-100 py-3 generate-btn">
                                    <div class="d-flex align-items-center justify-content-center">
                                        <i class="bi bi-check2-circle fs-5 me-2"></i>
                                        <span>Generate Certificate</span>
                                    </div>
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Hidden Inputs -->
                    <input type="hidden" id="lbl_transaction_id" name="lbl_transaction_id" value="${fn:escapeXml(transaction_id)}" data-short-hydrate="recommend_execution_of_certificate_rh-2" data-short-attributes="value" data-short-control="true">

                    <!-- Action Status -->
                    <div class="action-status mt-4" id="actionStatus" style="display: none;">
                        <div class="alert alert-success d-flex align-items-center border-0" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            <div id="statusMessage"></div>
                        </div>
                    </div>
                </div>

                <div class="d-flex align-items-center mb-3 mt-4">
                    <h6 class="fw-semibold text-primary mb-0">
                        <i class="bi bi-card-text me-2"></i>
                        Application Minutes
                    </h6>
                    <!-- <span class="ms-auto">
                        <button class="btn btn-sm btn-danger" id="btn_compose_concurrence_certificate_template">
                            <i class="bi bi-pencil-square me-1"></i>
                            Compose Template
                        </button>
                    </span> -->
                </div>
                <div class="card">
                    <div class="card-body">
                        <button class="btn btn-sm btn-primary btn_add_minutes_rh">
                            <i class="bi bi-plus"></i> Add Minutes
                        </button>
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody data-short-hydrate="recommend_execution_of_certificate_rh-3" data-short-content="true">
                                    <c:forEach items="${application_munites}" var="application_munites_row">
                                        <tr>
                                            <td class="fs-15">${fn:escapeXml(application_munites_row.am_description)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.ar_name)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_to_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_activity_date)}</td>
                                            <td>
                                                <button class="btn btn-sm btn-info text-dark view-minute-btn"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#viewMinutesModal"
                                                    data-minute-id="${fn:escapeXml(application_munites_row.am_id)}"
                                                    data-minute-description="${fn:escapeXml(application_munites_row.am_description)}"
                                                    data-minute-from="${fn:escapeXml(application_munites_row.ar_name)}"
                                                    data-minute-to="${fn:escapeXml(application_munites_row.am_to_officer)}"
                                                    data-minute-date="${fn:escapeXml(application_munites_row.am_activity_date)}"
                                                    data-minute-case-number="${fn:escapeXml(case_number)}"
                                                    data-minute-job-number="${fn:escapeXml(job_number)}"
                                                    data-minute-status="${fn:escapeXml(empty application_munites_row.status ? 'active' : application_munites_row.status)}">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>


            <!-- Footer -->
            <div class="modal-footer bg-light border-top-0">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle me-2"></i>
                    Close
                </button>
                <!-- <button type="button" class="btn btn-outline-primary" onclick="previewCertificate()">
                    <i class="bi bi-eye me-2"></i>
                    Preview
                </button>
                <button type="button" class="btn btn-outline-info" onclick="printCertificate()">
                    <i class="bi bi-printer me-2"></i>
                    Print
                </button> -->
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'review_of_statutory_fee'}">
<div class="modal fade modal-blur effect-scale" id="review_of_statutory_fee" tabindex="-1"
     aria-labelledby="reviewStatutoryFeesLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered modal-lg modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">
            <div class="modal-header border-0 text-white p-4" style="background:linear-gradient(120deg,#155e49,#218466)">
                <div class="d-flex align-items-center gap-3">
                    <span class="d-inline-flex align-items-center justify-content-center rounded-3 bg-white bg-opacity-10" style="width:48px;height:48px">
                        <i class="fas fa-clipboard-check text-success fs-4"></i>
                    </span>
                    <div>
                        <h5 class="modal-title mb-1 text-white" id="reviewStatutoryFeesLabel">Review Statutory Fees</h5>
                        <p class="mb-0 small text-white-50">Verify the assessed fee breakdown</p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white ms-auto" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4 bg-light bg-opacity-50">
                <div class="row g-3 mb-4">
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Job Number</div><div class="fw-semibold">${empty fn:trim(job_number) ? '--' : fn:trim(job_number)}</div></div></div>
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Applicant</div><div class="fw-semibold">${empty fn:trim(ar_name) ? '--' : fn:trim(ar_name)}</div></div></div>
                </div>
                <div class="card border-0 shadow-sm rounded-3 overflow-hidden">
                    <div class="card-header bg-white border-bottom py-3"><h6 class="mb-0 fw-bold"><i class="fas fa-list-ul me-2 text-success"></i>Fee Summary</h6></div>
                    <div class="table-responsive">
                        <table class="table align-middle mb-0">
                            <thead><tr><th class="ps-3">Fee Description</th><th class="text-end pe-3">Assessed Amount</th></tr></thead>
                            <tbody>
                                <tr><td class="ps-3"><i class="fas fa-gem me-2 text-muted"></i>Premium</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_premium">--</span></td></tr>
                                <tr><td class="ps-3"><i class="fas fa-seedling me-2 text-muted"></i>Ground Rent</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_ground_rent">--</span></td></tr>
                                <tr><td class="ps-3"><i class="fas fa-draw-polygon me-2 text-muted"></i>Plotting Fee</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_plotting_fee">--</span></td></tr>
                                <tr><td class="ps-3"><i class="fas fa-clipboard-check me-2 text-muted"></i>Regularization Fee</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_regularization_fee">--</span></td></tr>
                                <tr><td class="ps-3"><i class="fas fa-building me-2 text-muted"></i>Development Charge</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_development_charge">--</span></td></tr>
                                <tr><td class="ps-3"><i class="fas fa-stamp me-2 text-muted"></i>Registration Fees</td><td class="text-end pe-3 fw-semibold">GHS <span data-review-fee="statutory_registration_fees">--</span></td></tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="card-footer d-flex align-items-center justify-content-between bg-white p-3">
                        <span class="fw-bold text-uppercase small text-muted">Total Assessed Fees</span>
                        <span class="fs-5 fw-bold text-success">GHS <span id="review_statutory_fees_total">--</span></span>
                    </div>
                </div>
                <div class="alert alert-light border mt-3 mb-0 small text-muted"><i class="fas fa-info-circle me-2 text-success"></i>This is a read-only review of the statutory fee assessment.</div>
            </div>
            <div class="modal-footer bg-white border-top px-4 py-3"><button type="button" class="btn btn-success px-4" data-bs-dismiss="modal"><i class="fas fa-check me-2"></i>Close Review</button></div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'add_new_plotted_transaction'}">
<div class="modal fade modal-blur effect-slide map-modal" id="add_new_plotted_transaction" tabindex="-1"
     aria-labelledby="addNewPlottedTransactionLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header bg-success text-white border-bottom-0">
                <div>
                    <h5 class="modal-title text-white mb-1" id="addNewPlottedTransactionLabel">
                        <i class="fas fa-draw-polygon me-2"></i>
                        Confirm New Parcel Plotting
                    </h5>
                    <p class="mb-0 small opacity-75">Review the parcel geometry carefully before committing a new plotted transaction.</p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <div class="alert alert-success bg-success bg-opacity-10 border-success mb-4">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-map-marked-alt text-success fs-4 me-3 mt-1"></i>
                        <div>
                            <h6 class="mb-2 text-success">Plotting Review</h6>
                            <p class="mb-0">
                                This action stores the currently prepared parcel polygon as a new plotted transaction.
                                Use the visualizer to confirm the geometry aligns with the intended parcel before submission.
                            </p>
                        </div>
                    </div>
                </div>

                <div class="row g-4">
                    <div class="col-lg-5">
                        <div class="card border h-100">
                            <div class="card-header bg-light border-0">
                                <h6 class="mb-0"><i class="fas fa-code-branch me-2"></i>Parcel WKT</h6>
                            </div>
                            <div class="card-body">
                                <label for="plot_transaction_wkt_add" class="form-label fw-semibold">Polygon Coordinates</label>
                                <textarea class="form-control" id="plot_transaction_wkt_add" rows="8"
                                          placeholder="Parcel polygon in WKT format" data-short-hydrate="add_new_plotted_transaction-1" data-short-content="true" data-short-control="true">${parcel_wkt}</textarea>
                                <div class="d-flex flex-wrap gap-2 mt-3">
                                    <button type="button" class="btn btn-primary" id="btn_visualize_add_new_plotted_transaction">
                                        <i class="fas fa-map me-2"></i>Visualize Parcel
                                    </button>
                                    <button type="button" class="btn btn-outline-secondary open-inline-plot-full-view"
                                            data-source-input="#plot_transaction_wkt_add">
                                        <i class="fas fa-expand me-2"></i>Full Parcel View
                                    </button>
                                </div>
                                <div class="form-text mt-3">
                                    The WKT can be adjusted here if you need to confirm a refined polygon before plotting.
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-7">
                        <div class="card border h-100">
                            <div class="card-header bg-light border-0 d-flex justify-content-between align-items-center">
                                <h6 class="mb-0"><i class="fas fa-globe-africa me-2"></i>Parcel Map Preview</h6>
                                <span class="badge bg-success-subtle text-success border border-success-subtle">Add Plot</span>
                            </div>
                            <div class="card-body">
                                <div class="small text-muted mb-3">
                                    Click <strong>Visualize Parcel</strong> to render the polygon on the map before confirming the new plotted transaction.
                                </div>
                                <div class="map-container" id="lc-map__plot_add" style="min-height: 430px;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer bg-light border-top-0">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Close
                </button>
                <button type="button" class="btn btn-success" id="btn_confirm_add_new_plotted_transaction">
                    <i class="fas fa-check-circle me-2"></i>Confirm Parcel Plotting
                </button>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'delete_existing_plotted_transaction'}">
<div class="modal fade modal-blur effect-slide map-modal" id="delete_existing_plotted_transaction" tabindex="-1"
     aria-labelledby="deleteExistingPlottedTransactionLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header bg-danger text-white border-bottom-0">
                <div>
                    <h5 class="modal-title text-white mb-1" id="deleteExistingPlottedTransactionLabel">
                        <i class="fas fa-trash-alt me-2"></i>
                        Delete Existing Parcel Plot
                    </h5>
                    <p class="mb-0 small opacity-75">Inspect the plotted polygon one final time before removing it from the transaction flow.</p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <div class="alert alert-danger bg-danger bg-opacity-10 border-danger mb-4">
                    <div class="d-flex align-items-start">
                        <i class="fas fa-exclamation-triangle text-danger fs-4 me-3 mt-1"></i>
                        <div>
                            <h6 class="mb-2 text-danger">Deletion Review</h6>
                            <p class="mb-0">
                                Deleting a plotted parcel removes it from the current workflow context. Visualize the polygon
                                first so the correct parcel is being removed before you continue.
                            </p>
                        </div>
                    </div>
                </div>

                <div class="row g-4">
                    <div class="col-lg-5">
                        <div class="card border h-100">
                            <div class="card-header bg-light border-0">
                                <h6 class="mb-0"><i class="fas fa-code me-2"></i>Parcel WKT</h6>
                            </div>
                            <div class="card-body">
                                <label for="plot_transaction_wkt_delete" class="form-label fw-semibold">Polygon Coordinates</label>
                                <textarea class="form-control" id="plot_transaction_wkt_delete" rows="8"
                                          placeholder="Parcel polygon in WKT format" data-short-hydrate="delete_existing_plotted_transaction-1" data-short-content="true" data-short-control="true">${parcel_wkt}</textarea>
                                <div class="d-flex flex-wrap gap-2 mt-3">
                                    <button type="button" class="btn btn-danger" id="btn_visualize_delete_existing_plotted_transaction">
                                        <i class="fas fa-map me-2"></i>Visualize Parcel
                                    </button>
                                    <button type="button" class="btn btn-outline-secondary open-inline-plot-full-view"
                                            data-source-input="#plot_transaction_wkt_delete">
                                        <i class="fas fa-expand me-2"></i>Full Parcel View
                                    </button>
                                </div>
                                <div class="form-text mt-3">
                                    Confirm that the polygon shown here is the exact parcel plot you intend to remove.
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-7">
                        <div class="card border h-100">
                            <div class="card-header bg-light border-0 d-flex justify-content-between align-items-center">
                                <h6 class="mb-0"><i class="fas fa-map-marked me-2"></i>Parcel Map Preview</h6>
                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle">Delete Plot</span>
                            </div>
                            <div class="card-body">
                                <div class="small text-muted mb-3">
                                    Use the visualizer to confirm the parcel shape and location before deleting the plotted transaction.
                                </div>
                                <div class="map-container" id="lc-map__plot_delete" style="min-height: 430px;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer bg-light border-top-0">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Close
                </button>
                <button type="button" class="btn btn-danger" id="btn_confirm_delete_existing_plotted_transaction">
                    <i class="fas fa-trash me-2"></i>Confirm Parcel Deleting
                </button>
            </div>
        </div>
    </div>
</div>
</c:if>



<c:if test="${empty short_review_modal_id or short_review_modal_id == 'review_generated_concurrence_certificate'}">
<div class="modal fade modal-blur effect-scale" id="review_generated_concurrence_certificate" tabindex="-1"
	role="dialog" aria-labelledby="review_generated_concurrence_certificate" aria-hidden="true"
 data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="review_generated_concurrence_certificate_label">
                    <i class="fas fa-eye me-2"></i>
                    Review Generated Certificate
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				<!-- Description Section -->
				<div class="alert alert-info bg-info bg-opacity-10 border-info mb-4">
					<div class="d-flex">
						<i class="fas fa-info-circle fa-lg me-3 mt-1 text-info"></i>
						<div>
							<h6 class="alert-heading mb-2">About Generated Certificate Preview</h6>
							<p class="mb-2">Use this feature to review the composed certificate before final submission. The preview will display the formatted certificate exactly as it will appear when generated.</p>
						</div>
					</div>
				</div>
				
				
				
				<!-- Preview Action Section -->
				<div class="text-center p-4 border-dashed rounded-3 bg-light">
					<i class="fas fa-file-pdf text-warning fa-3x mb-3"></i>
					<h5 class="mb-3">Ready to Preview Generated Certificate</h5>
					<p class="text-muted mb-4">
						Click the button below to generate and view a preview of the certificate. 
						The preview will open in a new window for easy review and printing.
					</p>
					
					<div class="d-grid gap-2 d-md-flex justify-content-center">
						<button type="button" id="lc_btn_activate_final_concurrence_certificate_cs_rh_2" class="btn btn-warning btn-lg px-4">
							<i class="fas fa-eye me-2"></i> 
							<span class="fw-semibold">View Generated Certificate</span>
						</button>
					</div>
					
					<small class="text-muted d-block mt-3">
						<i class="fas fa-exclamation-circle me-1"></i>
						Note: Any unsaved changes will not appear in the preview.
					</small>
				</div>

                <!-- <div class="d-flex align-items-center mb-3 mt-4">
                    <h6 class="fw-semibold text-primary mb-0">
                        <i class="bi bi-card-text me-2"></i>
                        Application Minutes
                    </h6>
                </div>
                <div class="card">
                    <div class="card-body">
                        <button class="btn btn-sm btn-primary btn_add_minutes_rh">
                            <i class="bi bi-plus"></i> Add Minutes
                        </button>
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${application_munites}" var="application_munites_row">
                                        <tr>
                                            <td class="fs-15">${fn:escapeXml(application_munites_row.am_description)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.ar_name)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_to_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_activity_date)}</td>
                                            <td>
                                                <button class="btn btn-sm btn-info text-dark view-minute-btn"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#viewMinutesModal"
                                                    data-minute-id="${fn:escapeXml(application_munites_row.am_id)}"
                                                    data-minute-description="${fn:escapeXml(application_munites_row.am_description)}"
                                                    data-minute-from="${fn:escapeXml(application_munites_row.ar_name)}"
                                                    data-minute-to="${fn:escapeXml(application_munites_row.am_to_officer)}"
                                                    data-minute-date="${fn:escapeXml(application_munites_row.am_activity_date)}"
                                                    data-minute-case-number="${fn:escapeXml(case_number)}"
                                                    data-minute-job-number="${fn:escapeXml(job_number)}"
                                                    data-minute-status="${fn:escapeXml(empty application_munites_row.status ? 'active' : application_munites_row.status)}">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div> -->
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-danger"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Close Preview
				</button>
			</div>
		</div>
	</div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'request_for_file_creation'}">
<div class="modal fade modal-blur effect-scale" id="request_for_file_creation" tabindex="-1"
     role="dialog" aria-labelledby="request_for_file_creation_label" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header with Gradient -->
            <div class="modal-header bg-primary text-white border-0">
                <div>
                    <h5 class="modal-title text-white mb-0" id="request_for_file_creation_label">
                        <i class="bi bi-folder2-open me-2"></i>
                        Open File
                    </h5>
                    <p class="mb-0 small opacity-75 mt-1">
                        <i class="bi bi-info-circle me-1"></i>
                        This application process requires creation of a physical file at the file room
                    </p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <div class="modal-body p-4">
                
                <!-- Application Information Card -->
                <div class="card border-0 bg-light mb-4">
                    <div class="card-header bg-white bg-opacity-50 border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-file-text me-2 text-primary"></i>
                            Application Details
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-primary bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-briefcase text-primary mt-5 ms-2"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Job Number</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-1" data-short-content="true">${job_number}</strong>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-success bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person-badge text-success mt-5 ms-2"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Application Type</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-2" data-short-content="true">${business_process_sub_name}</strong>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-info bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person text-info"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Applicant</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-3" data-short-content="true">${ar_name}</strong>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-info bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person text-info"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">File Number</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-4" data-short-content="true">${file_number}</strong>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-info bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person text-info"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Deed Number</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-5" data-short-content="true">${deed_number}</strong>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-info bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person text-info"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Locality</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-6" data-short-content="true">${locality}</strong>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="d-flex align-items-center">
                                    <!-- <div class="avatar-sm bg-info bg-opacity-10 rounded-circle me-2">
                                        <i class="bi bi-person text-info"></i>
                                    </div> -->
                                    <div>
                                        <small class="text-muted d-block">Type of Transfer</small>
                                        <strong class="text-dark" data-short-hydrate="request_for_file_creation-7" data-short-content="true">${intended_parcel}</strong>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Batch Information Card -->
                <!-- <div class="card border-0 mb-4">
                    <div class="card-header bg-white border-0">
                        <h6 class="mb-0">
                            <i class="bi bi-collection me-2 text-primary"></i>
                            File Creation Information
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="alert alert-warning border-0">
                            <div class="d-flex">
                                <i class="bi bi-question-circle-fill fs-4 me-2"></i>
                                <div>
                                    <strong>Why physical file creation?</strong><br>
                                    <small>

                                    </small>
                                </div>
                            </div>
                        </div>
                        <small class="text-muted">Status: Ready for file creation</small>
                    </div>
                </div> -->
                
                <!-- Action Buttons -->
                <c:if test="${fn:containsIgnoreCase(business_process_sub_name, 'CONSENT') or fn:containsIgnoreCase(business_process_sub_name, 'CONCURRENCE')}">
                  <div class="d-flex gap-3">
                      <button class="btn btn-primary flex-grow-1 py-3" id="lc_btn_activate_final_concurrence_certificate_cs_rh_3">
                          <i class="bi bi-download me-2"></i>
                          Download Generated Certificate
                          <small class="d-block mt-1 fs-12">View and Download the certificate, and add to the physical file</small>
                      </button>
                      
                      <button class="btn btn-outline-secondary flex-grow-1 py-3" data-bs-dismiss="modal">
                          <i class="bi bi-x-circle me-2"></i>
                          Cancel
                          <small class="d-block mt-1 fs-12">Return to previous screen</small>
                      </button>
                  </div>
                </c:if>
                
            </div>

        </div>
    </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'recommend_execution_of_certificate_rlo'}">
<div class="modal fade modal-blur effect-scale" id="recommend_execution_of_certificate_rlo" tabindex="-1"
	role="dialog" aria-labelledby="recommend_execution_of_certificate_rlo" aria-hidden="true"
 data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="recommend_execution_of_certificate_rlo_label">
                    <i class="bi bi-file-earmark me-2"></i>
                    Recommend Execution of Certificate
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				
                <div class="card">
                    <div class="card-body">
                        <button class="btn btn-sm btn-primary btn_add_minutes_rh">
                            <i class="bi bi-plus"></i> Add Minutes
                        </button>
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody data-short-hydrate="recommend_execution_of_certificate_rlo-1" data-short-content="true">
                                    <c:forEach items="${application_munites}" var="application_munites_row">
                                        <tr>
                                            <td class="fs-15">${fn:escapeXml(application_munites_row.am_description)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_from_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_to_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_activity_date)}</td>
                                            <td>
                                                <button class="btn btn-sm btn-info text-dark view-minute-btn"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#viewMinutesModal"
                                                    data-minute-id="${fn:escapeXml(application_munites_row.am_id)}"
                                                    data-minute-description="${fn:escapeXml(application_munites_row.am_description)}"
                                                    data-minute-from="${fn:escapeXml(application_munites_row.ar_name)}"
                                                    data-minute-to="${fn:escapeXml(application_munites_row.am_to_officer)}"
                                                    data-minute-date="${fn:escapeXml(application_munites_row.am_activity_date)}"
                                                    data-minute-case-number="${fn:escapeXml(case_number)}"
                                                    data-minute-job-number="${fn:escapeXml(job_number)}"
                                                    data-minute-status="${fn:escapeXml(empty application_munites_row.status ? 'active' : application_munites_row.status)}">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-danger"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Close
				</button>
			</div>
		</div>
	</div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'review_generated_lrd_numbers'}">
<div class="modal fade modal-blur effect-scale" id="review_generated_lrd_numbers" tabindex="-1"
	role="dialog" aria-labelledby="review_generated_lrd_numbers" aria-hidden="true" data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="review_generated_lrd_numbers_label">
                    <i class="bi bi-file-earmark me-2"></i>
                    Generated Numbers
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				<div class="text-center mb-4">
					<div class="avatar-lg bg-success bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center mx-auto mb-3" style="width: 80px; height: 80px;">
						<i class="fas fa-check-circle text-success" style="font-size: 40px;"></i>
					</div>
					<h5 class="mb-1">Generated Numbers</h5>
					<p class="text-muted small">The following numbers have been generated for the application transaction</p>
				</div>
				
				<div class="card border shadow-none bg-light mb-3">
					<div class="card-body">
						
						<div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-info bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="fas fa-briefcase text-info"></i>
							</div>
							<div>
								<span class="text-muted small d-block">Job Number</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-1" data-short-content="true">${job_number}</strong>
							</div>
						</div>

            <div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-danger bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="ri-fingerprint-2-fill text-danger"></i>
							</div>
							<div>
								<span class="text-muted small d-block">GLPIN</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-2" data-short-content="true">${glpin}</strong>
							</div>
						</div>

            <div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-secondary bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="ri-calendar-2-line text-secondary"></i>
							</div>
							<div>
								<span class="text-muted small d-block">Registration Date</span>
                <fmt:parseDate value="${date_of_registration}" pattern="yyyy-MM-dd" var="parsedRegistrationDate"/>
                <fmt:formatDate value="${parsedRegistrationDate}" pattern="dd MMM yyyy" var="formattedRegistrationDate"/>
                <div class="fw-medium text-dark"></div>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-3" data-short-content="true">${empty formattedRegistrationDate ? '--' : formattedRegistrationDate}</strong>
							</div>
						</div>
 
            <div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-info bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="ri-time-line text-info"></i>
							</div>
							<div>
								<span class="text-muted small d-block">Registration Time</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-4" data-short-content="true">${empty time_of_registration ? '--' : time_of_registration}</strong>
							</div>
						</div>

						<div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-primary bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="fas fa-folder-open text-primary"></i>
							</div>
							<div>
								<span class="text-muted small d-block">File Number</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-5" data-short-content="true">${file_number}</strong>
							</div>
						</div>
						
						<div class="d-flex align-items-center mb-3 pb-2 border-bottom">
							<div class="avatar-sm bg-warning bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="fas fa-file-signature text-warning"></i>
							</div>
							<div>
								<span class="text-muted small d-block">Deed Number</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-6" data-short-content="true">${deed_number}</strong>
							</div>
						</div>
						
						<div class="d-flex align-items-center">
							<div class="avatar-sm bg-secondary bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center me-3">
								<i class="fas fa-hashtag text-secondary"></i>
							</div>
							<div>
								<span class="text-muted small d-block">Serial Number</span>
								<strong class="fs-5" data-short-hydrate="review_generated_lrd_numbers-7" data-short-content="true">${ls_number}</strong>
							</div>
						</div>
					</div>
				</div>
				
				<!-- <div class="alert alert-info border-0 mb-0">
					<div class="d-flex">
						<div class="flex-shrink-0">
							<i class="fas fa-info-circle fa-lg"></i>
						</div>
						<div class="flex-grow-1 ms-2">
							<small>
								<strong>Information Note:</strong> Please verify that all generated numbers are correct before proceeding. 
								These numbers will be used for all related documentation and transactions.
							</small>
						</div>
					</div>
				</div> -->
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-danger"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Close
				</button>
			</div>
		</div>
	</div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'check_interest_and_sub_interest_mother_file_for_deed'}">
<div class="modal fade" id="check_interest_and_sub_interest_mother_file_for_deed" tabindex="-1"
     aria-labelledby="checkInterestModalLabel" aria-hidden="true" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content border-0 shadow-lg">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="checkInterestModalLabelDeed">
          <i class="fas fa-archive me-2"></i>
          Check Interest and Sub-Interest Mother File
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        
        <!-- Search Form Card -->
        <div class="card mb-4">
          <div class="card-header bg-primary bg-opacity-10 text-primary">
            <h6 class="mb-0">
              <i class="fas fa-search me-2"></i>
              Search Mother File
            </h6>
          </div>
          <div class="card-body">
            <form id="linkSearchMotherfileInterest_deed" method="post">
              
              <!-- Search Type Selection -->
              <div class="mb-4">
                <label class="form-label fw-medium mb-3">
                  <i class="fas fa-filter me-1"></i>
                  Search By:
                </label>
                <div class="d-flex flex-wrap gap-3">
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="link_search_type__deed" 
                           id="rbtn_search_type10_d" value="job_number" required>
                    <label class="form-check-label" for="rbtn_search_type10_d">
                      Job Number
                    </label>
                  </div>
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="link_search_type__deed" 
                           id="rbtn_search_type11_d" value="certificate_number" required>
                    <label class="form-check-label" for="rbtn_search_type11_d">
                      File Number/ Deed Number/ Serial Number
                    </label>
                  </div>
                </div>
              </div>
              
              <!-- Search Input -->
              <div class="row g-3 align-items-end">
                <div class="col-md-8">
                  <div class="form-group">
                    <label for="link_search_value__deed" class="form-label fw-medium">
                      <i class="fas fa-keyboard me-1"></i>
                      Search Value
                    </label>
                    <div class="input-group">
                      <span class="input-group-text">
                        <i class="fas fa-search"></i>
                      </span>
                      <input class="form-control" id="link_search_value__deed" name="link_search_value__deed" 
                             type="text" placeholder="Enter job number or serial number or file number or deed number" required>
                    </div>
                  </div>
                </div>
                <div class="col-md-4">
                  <div class="form-group">
                    <button type="submit" class="btn btn-primary w-100" id="btnEnquiryJobSearch_deed">
                      <i class="fas fa-search me-2"></i>
                      Search
                    </button>
                  </div>
                </div>
                <div class="form-text">
                    Enter the job number or certificate number to search for mother file
                </div>
              </div>
              
            </form>
          </div>
        </div>
        
        <!-- Results Section -->
        <div class="card border-success" style="display:none" id="link-search-results-section__deed">
          <div class="card-header bg-success bg-opacity-10 text-success">
            <div class="d-flex justify-content-between align-items-center">
              <h6 class="mb-0">
                <i class="fas fa-file-alt me-2"></i>
                Search Results
              </h6>
              <span class="badge bg-success rounded-pill">Found</span>
            </div>
          </div>
          <div class="card-body">
            
            <!-- Loading State -->
            <div id="loadingResults_deed" class="text-center py-5 d-none">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
              <p class="mt-3 text-muted">Searching for mother file...</p>
            </div>
            
            <!-- Results Content -->
            <div id="resultsContent_deed" class="d-none">
              <div class="row g-4">
                
                <!-- Interest Number Card -->
                <div class="col-md-6">
                  <div class="card border-info h-100">
                    <div class="card-header bg-info bg-opacity-10 text-info">
                      <div class="d-flex justify-content-between align-items-center">
                        <h6 class="mb-0">
                          <i class="fas fa-hashtag me-2"></i>
                          Interest Number
                        </h6>
                        <span class="badge bg-info">Main</span>
                      </div>
                    </div>
                    <div class="card-body text-center p-4">
                      <div class="mb-3">
                        <i class="fas fa-key fa-3x text-info"></i>
                      </div>
                      <div class="display-value fs-5 fw-bold text-info mb-3" id="chk_interest_number_d">
                        -
                      </div>
                      <p class="text-muted small mb-0">
                        Primary interest identifier for the mother file
                      </p>
                    </div>
                  </div>
                </div>
                
                <!-- Sub-Interest Number Card -->
                <div class="col-md-6">
                  <div class="card border-warning h-100">
                    <div class="card-header bg-warning bg-opacity-10 text-warning">
                      <div class="d-flex justify-content-between align-items-center">
                        <h6 class="mb-0">
                          <i class="fas fa-layer-group me-2"></i>
                          Sub-Interest Number
                        </h6>
                        <span class="badge bg-warning">Secondary</span>
                      </div>
                    </div>
                    <div class="card-body text-center p-4">
                      <div class="mb-3">
                        <i class="fas fa-sitemap fa-3x text-warning"></i>
                      </div>
                      <div class="display-value fs-5 fw-bold text-warning mb-3" id="chk_sub_interest_number_d">
                        -
                      </div>
                      <p class="text-muted small mb-0">
                        Secondary interest identifier under the main interest
                      </p>
                    </div>
                  </div>
                </div>
                
              </div>
              
              <!-- Additional Information -->
              <div class="alert alert-info bg-info bg-opacity-10 border-info mt-4">
                <div class="d-flex">
                  <i class="fas fa-info-circle me-3 mt-1"></i>
                  <div>
                    <strong>About Interest Numbers:</strong>
                    <ul class="mb-0 mt-2 ps-3">
                      <li>Interest Number identifies the primary legal interest in the property</li>
                      <li>Sub-Interest Number identifies subsidiary interests or divisions</li>
                      <li>Both numbers are essential for complete mother file identification</li>
                      <li>Used for cross-referencing and legal documentation</li>
                    </ul>
                  </div>
                </div>
              </div>
              
            </div>
            
            <!-- No Results Message -->
            <div id="noResultsMessage" class="text-center py-5 d-none">
              <div class="mb-3">
                <i class="fas fa-file-excel fa-3x text-muted"></i>
              </div>
              <h6 class="text-muted">No Mother Files Found</h6>
              <p class="text-muted small">Try searching with a different job number or certificate number</p>
            </div>
            
          </div>
        </div>
        
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer bg-light border-top">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'link_to_mother_file_for_deed'}">
<div class="modal fade effect-scale modal-blur" id="link_to_mother_file_for_deed" tabindex="-1"
     aria-labelledby="linkToMotherFileModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content border-0 shadow-lg">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="linkToMotherFileModalLabel_deed">
          <i class="fas fa-link me-2"></i>
          Link to Mother File
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
         <input class="form-control" hidden id="linkedMotherFile_deed" value="${fn:escapeXml(mother_to_child_link_list)}" data-short-hydrate="link_to_mother_file_for_deed-1" data-short-attributes="value" data-short-control="true" />
         <div class="mb-3" id="htmlLinkedMotherFile_deed"></div>
        <!-- Search Form Card -->
        <div class="card">
          <div class="card-header bg-primary bg-opacity-10 text-primary">
            <h6 class="mb-0">
              <i class="fas fa-search me-2"></i>
              Search Mother File
            </h6>
          </div>
          <div class="card-body">
            <form id="linkSearchMotherfile__deed" method="post">
              
              <!-- Search Type Selection -->
              <div class="mb-4">
                <label class="form-label fw-medium mb-3">
                  <i class="fas fa-filter me-1"></i>
                  Search By:
                </label>
                <div class="d-flex flex-wrap gap-3">
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="link_search_type_deed" 
                           id="rbtn_search_type7_d" value="job_number" required>
                    <label class="form-check-label" for="rbtn_search_type7_d">
                      Job Number
                    </label>
                  </div>
                  <div class="form-check">
                    <input class="form-check-input" type="radio" name="link_search_type_deed" 
                           id="rbtn_search_type8_d" value="certificate_number" required>
                    <label class="form-check-label" for="rbtn_search_type8_d">
                      File Number/ Deed Number/ Serial Number
                    </label>
                  </div>
                </div>
              </div>
              
              <!-- Search Input -->
              <div class="row g-3 align-items-end">
                <div class="col-md-8">
                  <div class="form-group">
                    <label for="link_search_value_" class="form-label fw-medium">
                      <i class="fas fa-keyboard me-1"></i>
                      Search Value
                    </label>
                    <div class="input-group">
                      <span class="input-group-text">
                        <i class="fas fa-search"></i>
                      </span>
                      <input class="form-control" id="link_search_value_deed" name="link_search_value_deed" 
                             type="text" placeholder="Enter job number or serial number or job number or deed number" required>
                    </div>
                  </div>
                </div>
                <div class="col-md-4">
                  <div class="form-group">
                    <button type="submit" class="btn btn-primary w-100" id="btnEnquiryJobSearch">
                      <i class="fas fa-search me-2"></i>
                      Search
                    </button>
                  </div>
                </div>
              </div>
              
              <div class="form-text">
                Enter the job number or certificate number to search for mother file
              </div>
            </form>
          </div>
        </div>
        
        <!-- Search Results Card -->
        <div class="card border-success mt-4" style="display:none" id="link-search-results-section_deed">
          <div class="card-header bg-success bg-opacity-10 text-success">
            <div class="d-flex justify-content-between align-items-center">
              <h6 class="mb-0">
                <i class="fas fa-file-alt me-2"></i>
                Search Results
              </h6>
              <span class="badge bg-success" id="resultsCount_deed">0 results</span>
            </div>
          </div>
          <div class="card-body">
            <div class="table-responsive">
              <table class="table table-hover table-striped" id="link-search-results-table_deed">
                <thead class="table-light">
                  <tr>
                    <th width="25%">
                      <!-- <i class="fas fa-user me-1"></i> -->
                      Applicant Name
                    </th>
                    <th width="30%">
                      <!-- <i class="fas fa-certificate me-1"></i> -->
                     File Number/ Deed Number/ Serial Number
                    </th>
                    <th width="15%">
                      <!-- <i class="fas fa-hashtag me-1"></i> -->
                      Job Number
                    </th>
                    <th width="20%">
                      <!-- <i class="fas fa-map-marker-alt me-1"></i> -->
                      Locality
                    </th>
                    <th width="10%" class="text-end">
                      <!-- <i class="fas fa-cogs me-1"></i> -->
                      Actions
                    </th>
                  </tr>
                </thead>
                <tbody>
                  <!-- Results will be populated here -->
                </tbody>
              </table>
            </div>
            
            <!-- No Results Message -->
            <div id="noResultsMessage_deed" class="text-center py-5 d-none">
              <div class="mb-3">
                <i class="fas fa-file-excel fa-3x text-muted"></i>
              </div>
              <h6 class="text-muted">No Mother Files Found</h6>
              <p class="text-muted small">Try searching with a different job number or certificate number</p>
            </div>
            
            <!-- Loading State -->
            <div id="loadingResults_deed" class="text-center py-5 d-none">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
              <p class="mt-3 text-muted">Searching for mother files...</p>
            </div>
            
          </div>
        </div>
        
        <div class="card mt-2">
            <div class="card-header bg-primary bg-opacity-10 text-primary">
                <h6 class="mb-0">
                    <i class="fas fa-link me-2"></i>
                    Link Application to Mother File
                </h6>
            </div>
            <div class="card-body">
                
                <!-- Search Type Selection -->
                <div class="mb-4">
                    <label class="form-label fw-medium mb-3">
                        <i class="fas fa-filter me-1"></i>
                        Search By:
                    </label>
                    <div class="d-flex flex-wrap gap-3">
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="rbtn_search_type_deed" 
                                id="rbtn_search_type5_d" value="job_number" required>
                            <label class="form-check-label" for="rbtn_search_type5_d">
                                Job Number
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="rbtn_search_type_deed" 
                                id="rbtn_search_type6_d" value="certificate_number" required>
                            <label class="form-check-label" for="rbtn_search_type6_d">
                               File Number/ Deed Number/ Serial Number
                            </label>
                        </div>
                    </div>
                </div>
                
                <!-- Search Input and Button -->
                <div class="row g-3 align-items-end">
                    <div class="col-md-8">
                        <div class="form-group">
                            <label for="lrd_search_for_mother_transction_to_child_deed" class="form-label fw-medium">
                                <i class="fas fa-search me-1"></i>
                                Search Value
                            </label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-file-contract"></i>
                                </span>
                                <input class="form-control bg-light" id="lrd_search_for_mother_transction_to_child_deed" 
                                    name="lrd_search_for_mother_transction_to_child_deed" type="text"  style="cursor: not-allowed;"
                                    placeholder="Enter Job Number or Serial Number or File Number or Deed Number of the Mother File" readonly required>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="form-group">
                            <button type="button" class="btn btn-primary w-100" 
                                    id="lrd_btn_search_for_mother_transction_to_child_deed"
                                    data-bs-toggle="tooltip" data-bs-placement="top" title="Search and Link">
                                <i class="fas fa-link me-2"></i>
                                Link Application
                            </button>
                        </div>
                    </div>
                    <div class="form-text">
                        Enter the Job Number or Certificate Number of the mother file to link
                    </div>
                </div>
                
                <!-- Optional: Information Alert -->
                <div class="alert alert-info bg-info bg-opacity-10 border-info mt-4">
                    <div class="d-flex">
                        <i class="fas fa-info-circle me-3 mt-1"></i>
                        <div>
                            <strong>About Linking:</strong>
                            <p class="mb-0 mt-2">
                                Linking applications to mother files creates a relationship between the current application 
                                and existing mother file records for reference and tracking purposes.
                            </p>
                        </div>
                    </div>
                </div>
                
            </div>
        </div>
        
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer bg-light border-top">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'enter_transaction_details_for_deed'}">
<div class="modal fade effect-scale modal-blur" id="enter_transaction_details_for_deed" tabindex="-1" 
     aria-labelledby="enter_transaction_details_for_deed_label" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-fullscreen modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white">
                <div>
                    <h5 class="modal-title text-white mb-0" id="enter_transaction_details_for_deed_label">
                        <i class="fas fa-file-contract me-2"></i>
                        Enter Transaction Details
                    </h5>
                    <p class="mb-0 small opacity-75 mt-1">Complete the deed transaction information below</p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                <div class="row">
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        <form id="form_transaction_details" novalidate>
                            <input type="hidden" id="td_id" name="td_id" value="0">
                            
                            <!-- Basic Information Section -->
                            <div class="card mb-4">
                                <div class="card-header bg-primary bg-opacity-10 border-primary">
                                    <h6 class="mb-0 text-primary">
                                        <i class="fas fa-info-circle me-2"></i>
                                        Basic Information
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="row g-3">
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_region" name="region" 
                                                    placeholder="Region" value="${fn:escapeXml(region)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-1" data-short-attributes="value" data-short-control="true">
                                                <label for="td_region">
                                                    <i class="fas fa-map-marker-alt me-1 text-muted"></i>
                                                    Region
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_reference_number" name="reference_number" 
                                                    placeholder="Reference Number" value="${fn:escapeXml(glpin)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-2" data-short-attributes="value" data-short-control="true">
                                                <label for="td_reference_number">
                                                    <i class="fas fa-hashtag me-1 text-muted"></i>
                                                    Reference Number
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_file_number" name="file_number" 
                                                    placeholder="File Number" value="${fn:escapeXml(file_number)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-3" data-short-attributes="value" data-short-control="true">
                                                <label for="td_file_number">
                                                    <i class="fas fa-folder-open me-1 text-muted"></i>
                                                    File Number
                                                </label>
                                            </div>
                                        </div>
                                        <!-- <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control" id="td_property_number" name="property_number" 
                                                    placeholder="Property Number">
                                                <label for="td_property_number">
                                                    <i class="fas fa-home me-1 text-muted"></i>
                                                    Property Number
                                                </label>
                                            </div>
                                        </div> -->
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="date" class="form-control" id="td_submission_date" name="submission_date" 
                                                    placeholder="Submission Date" value="${fn:escapeXml(created_date)}"  data-short-hydrate="enter_transaction_details_for_deed-4" data-short-attributes="value" data-short-control="true">
                                                <label for="td_submission_date">
                                                    <i class="fas fa-calendar-alt me-1 text-muted"></i>
                                                    Submission Date
                                                </label>
                                            </div>
                                        </div>
                                        <!-- <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="date" class="form-control" id="td_entered_date" name="entered_date" 
                                                    placeholder="Entered Date">
                                                <label for="td_entered_date">
                                                    <i class="fas fa-clock me-1 text-muted"></i>
                                                    Entered Date
                                                </label>
                                            </div>
                                        </div> -->
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Deed Information Section -->
                            <div class="card mb-4">
                                <div class="card-header bg-info bg-opacity-10 border-info">
                                    <h6 class="mb-0 text-info">
                                        <i class="fas fa-file-signature me-2"></i>
                                        Deed Information
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="row g-3">
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_deed_number" name="deed_number" 
                                                    placeholder="Deed Number" value="${fn:escapeXml(deed_number)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-5" data-short-attributes="value" data-short-control="true">
                                                <label for="td_deed_number">
                                                    <i class="fas fa-file-alt me-1 text-muted"></i>
                                                    Deed Number
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_serial_number" name="serial_number" 
                                                    placeholder="Serial Number" value="${fn:escapeXml(ls_number)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-6" data-short-attributes="value" data-short-control="true">
                                                <label for="td_serial_number">
                                                    <i class="fas fa-barcode me-1 text-muted"></i>
                                                    Serial Number
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="date" class="form-control bg-light" id="td_instrument_date" name="instrument_date" 
                                                    placeholder="Instrument Date" value="${fn:escapeXml(date_of_document)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-7" data-short-attributes="value" data-short-control="true">
                                                <label for="td_instrument_date">
                                                    <i class="fas fa-calendar-check me-1 text-muted"></i>
                                                    Instrument Date
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_instrument_type" name="instrument_type" 
                                                    placeholder="Instrument Type" value="${fn:escapeXml(nature_of_instrument)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-8" data-short-attributes="value" data-short-control="true">
                                                <label for="td_instrument_type">
                                                    <i class="fas fa-tag me-1 text-muted"></i>
                                                    Instrument Type
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_doc_number" name="doc_number" 
                                                    placeholder="Job Number" value="${fn:escapeXml(job_number)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-9" data-short-attributes="value" data-short-control="true">
                                                <label for="td_doc_number">
                                                    <i class="fas fa-file-pdf me-1 text-muted"></i>
                                                    Job Number
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control bg-light" id="td_term" name="term" 
                                                    placeholder="Term" value="${fn:escapeXml(term)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-10" data-short-attributes="value" data-short-control="true">
                                                <label for="td_term">
                                                    <i class="fas fa-hourglass-half me-1 text-muted"></i>
                                                    Term
                                                </label>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="date" class="form-control bg-light" id="td_commencement_date" name="commencement_date" 
                                                    placeholder="Commencement Date" value="${fn:escapeXml(commencement_date)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-11" data-short-attributes="value" data-short-control="true">
                                                <label for="td_commencement_date">
                                                    <i class="fas fa-play-circle me-1 text-muted"></i>
                                                    Commencement Date
                                                </label>
                                            </div>
                                        </div>
                                        <!-- <div class="col-md-4">
                                            <div class="form-floating">
                                                <input type="text" class="form-control" id="td_purpose" name="purpose" 
                                                    placeholder="Purpose">
                                                <label for="td_purpose">
                                                    <i class="fas fa-bullseye me-1 text-muted"></i>
                                                    Purpose
                                                </label>
                                            </div>
                                        </div> -->
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Party Information Section -->
                            <div class="card mb-4">
                                <div class="card-header bg-success bg-opacity-10 border-success">
                                    <h6 class="mb-0 text-success">
                                        <i class="fas fa-users me-2"></i>
                                        Party Information
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="row g-3">
                                        <!-- Party 1 (Plaintiff) -->
                                        <div class="col-md-6">
                                            <div class="card h-100 border">
                                                <div class="card-header bg-light">
                                                    <h6 class="mb-0">
                                                        <i class="fas fa-user-shield me-1 text-primary"></i>
                                                        Party 1 - Grantor
                                                    </h6>
                                                </div>
                                                <div class="card-body">
                                                    <div class="mb-3">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-user me-1 text-muted"></i>
                                                            Name
                                                        </label>
                                                        <textarea class="form-control" id="td_party1_plaintiff" name="party1_plaintiff" 
                                                                rows="2" placeholder="Enter plaintiff name"></textarea>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-phone me-1 text-muted"></i>
                                                            Telephone Number
                                                        </label>
                                                        <input type="tel" class="form-control" id="td_party1_plaintiff_tel_no" 
                                                            name="party1_plaintiff_tel_no" placeholder="+233 XX XXX XXXX">
                                                    </div>
                                                    <div class="mb-0">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-envelope me-1 text-muted"></i>
                                                            Email Address
                                                        </label>
                                                        <input type="email" class="form-control" id="td_party1_plaintiff_email" 
                                                            name="party1_plaintiff_email" placeholder="email@example.com">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Party 2 (Defendant) -->
                                        <div class="col-md-6">
                                            <div class="card h-100 border">
                                                <div class="card-header bg-light">
                                                    <h6 class="mb-0">
                                                        <i class="fas fa-user-graduate me-1 text-danger"></i>
                                                        Party 2 - Grantee
                                                    </h6>
                                                </div>
                                                <div class="card-body">
                                                    <div class="mb-3">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-user me-1 text-muted"></i>
                                                            Name
                                                        </label>
                                                        <textarea class="form-control" id="td_party2_defendant" name="party2_defendant" 
                                                                rows="2" placeholder="Enter defendant name"></textarea>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-phone me-1 text-muted"></i>
                                                            Telephone Number
                                                        </label>
                                                        <input type="tel" class="form-control" id="td_party2_defendant_tel_no" 
                                                            name="party2_defendant_tel_no" placeholder="+233 XX XXX XXXX">
                                                    </div>
                                                    <div class="mb-0">
                                                        <label class="form-label fw-medium">
                                                            <i class="fas fa-envelope me-1 text-muted"></i>
                                                            Email Address
                                                        </label>
                                                        <input type="email" class="form-control" id="td_party2_defendant_email" 
                                                            name="party2_defendant_email" placeholder="email@example.com">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Financial Information Section -->
                            <div class="card mb-4">
                                <div class="card-header bg-warning bg-opacity-10 border-warning">
                                    <h6 class="mb-0 text-warning">
                                        <i class="fas fa-coins me-2"></i>
                                        Financial Information
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="row g-3">
                                        <div class="col-md-4">
                                            <label class="form-label fw-medium">
                                                <i class="fas fa-money-bill-wave me-1 text-muted"></i>
                                                Consideration
                                            </label>
                                            <div class="input-group">
                                                <input type="number" class="form-control bg-light" id="td_consideration" name="consideration" 
                                                    placeholder="Amount" value="${fn:escapeXml(consideration_fee)}" readonly style="cursor: not-allowed;" data-short-hydrate="enter_transaction_details_for_deed-12" data-short-attributes="value" data-short-control="true">
                                                <select class="form-select" id="td_consideration_currency" name="consideration_currency" 
                                                        style="max-width: 100px;">
                                                    <option value="GHS">GHS</option>
                                                    <option value="USD">USD</option>
                                                    <option value="GBP">GBP</option>
                                                    <option value="EUR">EUR</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label fw-medium">
                                                <i class="fas fa-gem me-1 text-muted"></i>
                                                Premium
                                            </label>
                                            <div class="input-group">
                                                <input type="number" class="form-control" id="td_premium" name="premium" 
                                                    placeholder="Amount">
                                                <select class="form-select" id="td_premium_currency" name="premium_currency" 
                                                        style="max-width: 100px;">
                                                    <option value="GHS">GHS</option>
                                                    <option value="USD">USD</option>
                                                    <option value="GBP">GBP</option>
                                                    <option value="EUR">EUR</option>
                                                </select>
                                            </div>
                                        </div>
                                        <!-- <div class="col-md-4">
                                            <label for="td_compensation_status">
                                                <i class="fas fa-hand-holding-usd me-1 text-muted"></i>
                                                Compensation Status
                                            </label>
                                            <select class="form-select" id="td_compensation_status" name="compensation_status">
                                                <option value="">Select Status</option>
                                                <option value="Paid">Paid</option>
                                                <option value="Pending">Pending</option>
                                                <option value="Partially Paid">Partially Paid</option>
                                                <option value="Not Applicable">Not Applicable</option>
                                            </select>
                                        </div> -->
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Remarks Section -->
                            <div class="card mb-4">
                                <div class="card-header bg-secondary bg-opacity-10 border-secondary">
                                    <h6 class="mb-0 text-secondary">
                                        <i class="fas fa-comment-dots me-2"></i>
                                        Additional Information
                                    </h6>
                                </div>
                                <div class="card-body">
                                    <div class="mb-0">
                                        <label class="form-label fw-medium">
                                            <i class="fas fa-sticky-note me-1 text-muted"></i>
                                            Remarks / Comments
                                        </label>
                                        <textarea class="form-control" id="td_remarks" name="remarks" rows="3" 
                                                placeholder="Enter any additional remarks or comments..."></textarea>
                                    </div>
                                </div>
                            </div>
                            
                        </form>
                    </div>

                    <!-- Right Column -->
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        
                        <div class="_gated_workflow_documents"></div>
                    </div>
                </div>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light">
                <div class="d-flex justify-content-between w-100 align-items-center">
                    <div class="text-muted small">
                        <i class="fas fa-info-circle me-1"></i>
                        All fields marked with * are required
                    </div>
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times me-1"></i>
                            Cancel
                        </button>
                        <button type="reset" class="btn btn-outline-warning" id="btn_reset_transaction">
                            <i class="fas fa-undo-alt me-1"></i>
                            Reset
                        </button>
                        <button type="submit" class="btn btn-primary" id="btn_save_transaction" form="form_transaction_details">
                            <i class="fas fa-save me-1"></i>
                            Save Transaction
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'verify_transaction_details_for_deed'}">
<div class="modal fade effect-scale modal-blur" id="verify_transaction_details_for_deed" tabindex="-1"
     aria-labelledby="verifyTransactionDetailsForDeedModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-xl">
    <div class="modal-content border-0 shadow-lg">
      
      <!-- Modal Header -->
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="verifyTransactionDetailsForDeedModalLabel">
          <i class="fas fa-file-contract me-2"></i>
          Verify Transactions Details on Mother File
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        
        <!-- Header with Add Button -->
        <div class="d-flex justify-content-between align-items-center mb-4">
          <div>
            <h6 class="mb-0">
              <i class="fas fa-list-ul me-2 text-danger"></i>
              Transaction Records
            </h6>
            <small class="text-muted">List of all transaction details on the mother file</small>
          </div>
          <button type="button" class="btn btn-danger enter_transaction_details_for_deed" 
                  data-bs-toggle="tooltip" data-bs-placement="top" title="Add New Transaction">
            <i class="fas fa-plus-circle me-2"></i>
            Add New Transaction
          </button>
        </div>
        
        <!-- Table -->
        <div class="table-responsive">
          <table class="table table-hover table-sm" id="lrd_encumberance_details_dataTable">
            <thead class="table-light">
              <tr>
                <th width="15%">
                  <i class="fas fa-hashtag me-1"></i>
                  Registered No.
                </th>
                <th width="15%">
                  <i class="fas fa-calendar-alt me-1"></i>
                  Date of Instrument
                </th>
                <th width="15%">
                  <i class="fas fa-calendar-check me-1"></i>
                  Date of Registration
                </th>
                <th width="40%">
                  <i class="fas fa-file-alt me-1"></i>
                  Memorials
                </th>
                <!-- <th width="15%">
                  <i class="fas fa-sticky-note me-1"></i>
                  Remarks
                </th> -->
                <th width="10%">
                  <i class="fas fa-list-ol me-1"></i>
                  Entry No.
                </th>
                <th width="5%" class="text-center">
                  <i class="fas fa-cog me-1"></i>
                  Actions
                </th>
              </tr>
            </thead>
            <tbody>
              <!-- Data will be populated here -->
            </tbody>
          </table>
        </div>
        
        <!-- Empty State -->
        <div class="text-center py-5" id="noEncumbrancesMc">
          <div class="mb-3">
            <i class="fas fa-file-contract fa-3x text-muted"></i>
          </div>
          <h6 class="text-muted mb-2">No Encumbrance Records Found</h6>
          <p class="text-muted small">Click "Add Encumbrance" to create new encumbrance transactions</p>
        </div>
        
        <!-- Loading State -->
        <div class="text-center py-5 d-none" id="loadingEncumbrances">
          <div class="spinner-border text-danger" role="status">
            <span class="visually-hidden">Loading...</span>
          </div>
          <p class="mt-3 text-muted">Loading encumbrance records...</p>
        </div>
        
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer bg-light border-top">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'update_file_number'}">
<div class="modal fade effect-fade modal-blur" id="update_file_number" tabindex="-1"
     aria-labelledby="updateFileNumberLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-md">
    <div class="modal-content border-0">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="updateFileNumberLabel">
          <i class="fas fa-folder-open me-2"></i>
          Update File Number
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        <div class="mb-3">
          <label for="lc_txt_file_number" class="form-label">
            <i class="fas fa-hashtag me-1"></i>
            File Number:
          </label>
          <div class="input-group">
            <span class="input-group-text">
              <i class="fas fa-file"></i>
            </span>
            <input type="text" class="form-control form-control-lg bg-light" id="lc_txt_file_number_up" placeholder="Enter file number" value="${fn:escapeXml(file_number)}" data-short-hydrate="update_file_number-1" data-short-attributes="value" data-short-control="true" />
          </div>
        </div>
        
        <div class="mt-4">
          <button type="button" id="lc_btn_update_file_number" 
                  class="btn btn-primary w-100 py-2" 
                  value="Update">
            <i class="fas fa-save me-2"></i>
            Update File Number
          </button>
        </div>
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'update_deed_number'}">
<div class="modal fade effect-fade modal-blur" id="update_deed_number" tabindex="-1"
     aria-labelledby="updateDeedNumberLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-md">
    <div class="modal-content border-0">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="updateDeedNumberLabel">
          <i class="fas fa-folder-open me-2"></i>
          Update Deed Number
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        <div class="mb-3">
          <label for="lc_txt_deed_number" class="form-label">
            <i class="fas fa-hashtag me-1"></i>
            Deed Number:
          </label>
          <div class="input-group">
            <span class="input-group-text">
              <i class="fas fa-file"></i>
            </span>
            <input type="text" class="form-control form-control-lg bg-light" id="lc_txt_deed_number_up" placeholder="Enter new deed number" value="${fn:escapeXml(deed_number)}" data-short-hydrate="update_deed_number-1" data-short-attributes="value" data-short-control="true" />
          </div>
        </div>
        
        <div class="mt-4">
          <button type="button" id="lc_btn_update_deed_number" 
                  class="btn btn-primary w-100 py-2" 
                  value="Update">
            <i class="fas fa-save me-2"></i>
            Update Deed Number
          </button>
        </div>
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'update_serial_number'}">
<div class="modal fade effect-fade modal-blur" id="update_serial_number" tabindex="-1"
     aria-labelledby="updateSerialNumberLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-md">
    <div class="modal-content border-0">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="updateSerialNumberLabel">
          <i class="fas fa-folder-open me-2"></i>
          Update Serial Number
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        <div class="mb-3">
          <label for="lc_txt_serial_number" class="form-label">
            <i class="fas fa-hashtag me-1"></i>
            Serial Number:
          </label>
          <div class="input-group">
            <span class="input-group-text">
              <i class="fas fa-file"></i>
            </span>
            <input type="text" class="form-control form-control-lg bg-light" id="lc_txt_serial_number_up" placeholder="Enter new serial number" value="${fn:escapeXml(ls_number)}" data-short-hydrate="update_serial_number-1" data-short-attributes="value" data-short-control="true" />
          </div>
        </div>
        
        <div class="mt-4">
          <button type="button" id="lc_btn_update_serial_number" 
                  class="btn btn-primary w-100 py-2" 
                  value="Update">
            <i class="fas fa-save me-2"></i>
            Update Serial Number
          </button>
        </div>
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'final_lrd_vetting'}">
<div class="modal fade effect-scale modal-blur" id="final_lrd_vetting" tabindex="-1"
     aria-labelledby="finalLrdVettingLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-fullscreen">
    <div class="modal-content border-0 final-vetting-shell">
      <div class="modal-header border-0 px-4 px-lg-5 pt-4 pb-0 justify-content-end">
        <button type="button" class="btn-close ms-3 mt-2" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <div class="final-vetting-hero p-4 p-lg-5 mb-4">
          <div class="d-flex flex-column flex-xl-row align-items-xl-start justify-content-between gap-4">
            <div>
              <div class="d-inline-flex align-items-center gap-2 px-3 py-2 mb-3 final-vetting-soft">
                <i class="fas fa-shield-alt"></i>
                <span class="fw-semibold">Final LRD Vetting Workspace</span>
              </div>
              <h3 class="mb-2 text-white" id="finalLrdVettingLabel">Review, validate and finalize in one place</h3>
              <p class="mb-0 opacity-75">
                Parcel review, root of title vetting and certificate composition are grouped here so the team can complete the final checks without bouncing between modals.
              </p>
            </div>
            <div class="row g-3 flex-grow-1">
              <div class="col-sm-6 col-xl-4">
                <div class="final-vetting-soft p-3 h-100">
                  <div class="small opacity-75 mb-1">Case Number</div>
                  <div class="fw-bold" data-short-hydrate="final_lrd_vetting-1" data-short-content="true"><small>${empty fn:trim(case_number) ? '--' : fn:trim(case_number)}</small></div>
                </div>
              </div>
              <div class="col-sm-6 col-xl-4">
                <div class="final-vetting-soft p-3 h-100">
                  <div class="small opacity-75 mb-1">Job Number</div>
                  <div class="fw-bold" data-short-hydrate="final_lrd_vetting-2" data-short-content="true"><small>${empty fn:trim(job_number) ? '--' : fn:trim(job_number)}</small></div>
                </div>
              </div>
              <div class="col-sm-6 col-xl-4">
                <div class="final-vetting-soft p-3 h-100">
                  <div class="small opacity-75 mb-1">Applicant</div>
                  <div class="fw-bold" data-short-hydrate="final_lrd_vetting-3" data-short-content="true"><small>${empty fn:trim(ar_name) ? '--' : fn:trim(ar_name)}</small></div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="row g-4 mb-4">
          <div class="col-md-6 col-xl-3">
            <div class="final-vetting-stat">
              <div class="final-vetting-stat-label mb-2">Parcel GLPIN</div>
              <div class="final-vetting-stat-value" data-short-hydrate="final_lrd_vetting-4" data-short-content="true">${empty fn:trim(glpin) ? '--' : fn:trim(glpin)}</div>
            </div>
          </div>
          <div class="col-md-6 col-xl-3">
            <div class="final-vetting-stat">
              <div class="final-vetting-stat-label mb-2">Certificate Number</div>
              <div class="final-vetting-stat-value" data-short-hydrate="final_lrd_vetting-5" data-short-content="true">${empty fn:trim(certificate_number) ? '--' : fn:trim(certificate_number)}</div>
            </div>
          </div>
          <div class="col-md-6 col-xl-3">
            <div class="final-vetting-stat">
              <div class="final-vetting-stat-label mb-2">Registered Number</div>
              <div class="final-vetting-stat-value" data-short-hydrate="final_lrd_vetting-6" data-short-content="true">${empty fn:trim(registered_number) ? '--' : fn:trim(registered_number)}</div>
            </div>
          </div>
          <div class="col-md-6 col-xl-3">
            <div class="final-vetting-stat">
              <div class="final-vetting-stat-label mb-2">Certificate Type</div>
              <div class="final-vetting-stat-value" data-short-hydrate="final_lrd_vetting-7" data-short-content="true">${empty fn:trim(certificate_type) ? '--' : fn:trim(certificate_type)}</div>
            </div>
          </div>
        </div>

        <div class="row g-4 align-items-start">
          <div class="col-12 col-xl-6">
            <div class="final-vetting-column-inner">
            <div class="card final-vetting-card h-100">
              <div class="card-header bg-white border-0 pb-0 px-4 pt-4">
                <div class="d-flex align-items-start justify-content-between gap-3">
                  <div>
                    <div class="final-vetting-section-title">
                      <i class="fas fa-map-marked-alt text-primary me-2"></i>
                      Parcel and transaction review
                    </div>
                    <div class="final-vetting-subtle small mt-1">Cross-check the transaction, location, financials and final confirmation details.</div>
                  </div>
                  <span class="badge bg-light text-primary border border-primary">Stage 1</span>
                </div>
              </div>
              <div class="card-body p-4">
                <ul class="nav nav-pills flex-wrap mb-3 final-vetting-pill-nav" role="tablist">
                  <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="flv-details-tab" data-bs-toggle="tab"
                            data-bs-target="#flv-details" type="button" role="tab">
                      Details
                    </button>
                  </li>
                  <li class="nav-item" role="presentation">
                    <button class="nav-link" id="flv-location-tab" data-bs-toggle="tab"
                            data-bs-target="#flv-location" type="button" role="tab">
                      Location
                    </button>
                  </li>
                  <li class="nav-item" role="presentation">
                    <button class="nav-link" id="flv-financial-tab" data-bs-toggle="tab"
                            data-bs-target="#flv-financial" type="button" role="tab">
                      Financials
                    </button>
                  </li>
                  <li class="nav-item" role="presentation">
                    <button class="nav-link" id="flv-map-tab" data-bs-toggle="tab"
                            data-bs-target="#flv-map" type="button" role="tab">
                      Map
                    </button>
                  </li>
                </ul>

                <div class="tab-content">
                  <div class="tab-pane fade show active" id="flv-details" role="tabpanel">
                    <div class="row g-3">
                      <div class="col-lg-6">
                        <div class="card border h-100">
                          <div class="card-header bg-light border-0 py-3">
                            <h6 class="mb-0"><i class="fas fa-file-contract me-2"></i>Basic information</h6>
                          </div>
                          <div class="card-body">
                            <div class="row g-3">
                              <div class="col-sm-6">
                                <div class="small text-muted">Transaction Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-8" data-short-content="true">${empty fn:trim(transaction_number) ? '--' : fn:trim(transaction_number)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Regional Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-9" data-short-content="true">${empty fn:trim(regional_number) ? '--' : fn:trim(regional_number)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Date of Document</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-10" data-short-content="true">${empty fn:trim(date_of_document) ? '--' : fn:trim(date_of_document)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Date of Registration</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-11" data-short-content="true">${empty fn:trim(date_of_registration) ? '--' : fn:trim(date_of_registration)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Nature of Instrument</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-12" data-short-content="true">${empty fn:trim(nature_of_instrument) ? '--' : fn:trim(nature_of_instrument)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Type of Interest</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-13" data-short-content="true">${empty fn:trim(type_of_interest) ? '--' : fn:trim(type_of_interest)}</div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="col-lg-6">
                        <div class="card border h-100">
                          <div class="card-header bg-light border-0 py-3">
                            <h6 class="mb-0"><i class="fas fa-calendar-alt me-2"></i>Term and renewal</h6>
                          </div>
                          <div class="card-body">
                            <div class="row g-3">
                              <div class="col-sm-6">
                                <div class="small text-muted">Term</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-14" data-short-content="true">${empty fn:trim(term) ? '--' : fn:trim(term)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Type of Use</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-15" data-short-content="true">${empty fn:trim(type_of_use) ? '--' : fn:trim(type_of_use)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Commencement Date</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-16" data-short-content="true">${empty fn:trim(commencement_date) ? '--' : fn:trim(commencement_date)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Option for Renewal</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-17" data-short-content="true">${empty fn:trim(renewal_term) ? '--' : fn:trim(renewal_term)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Certificate Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-18" data-short-content="true">${empty fn:trim(certificate_number) ? '--' : fn:trim(certificate_number)}</div>
                              </div>
                              <div class="col-sm-6">
                                <div class="small text-muted">Date of Issue</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-19" data-short-content="true">${empty fn:trim(date_of_issue) ? '--' : fn:trim(date_of_issue)}</div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="col-12">
                        <div class="card border">
                          <div class="card-header bg-light border-0 py-3">
                            <h6 class="mb-0"><i class="fas fa-certificate me-2"></i>Registration and planning details</h6>
                          </div>
                          <div class="card-body">
                            <div class="row g-3">
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Plan Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-20" data-short-content="true">${empty fn:trim(plan_no) ? '--' : fn:trim(plan_no)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">LTR Plan Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-21" data-short-content="true">${empty fn:trim(ltr_plan_no) ? '--' : fn:trim(ltr_plan_no)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Registry Map Ref</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-22" data-short-content="true">${empty fn:trim(registry_mapref) ? '--' : fn:trim(registry_mapref)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">CC Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-23" data-short-content="true">${empty fn:trim(cc_no) ? '--' : fn:trim(cc_no)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">GLPIN</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-24" data-short-content="true">${empty fn:trim(glpin) ? '--' : fn:trim(glpin)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Interest Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-25" data-short-content="true">${empty fn:trim(interest_number) ? '--' : fn:trim(interest_number)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Sub-Interest Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-26" data-short-content="true">${empty fn:trim(sub_interest_number) ? '--' : fn:trim(sub_interest_number)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Registered Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-27" data-short-content="true">${empty fn:trim(registered_number) ? '--' : fn:trim(registered_number)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Type of Plotting</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-28" data-short-content="true">${empty fn:trim(smd_type_of_plotting) ? '--' : fn:trim(smd_type_of_plotting)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">SMD Reference Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-29" data-short-content="true">${empty fn:trim(smd_reference_number) ? '--' : fn:trim(smd_reference_number)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Publication Date</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-30" data-short-content="true">${empty fn:trim(publicity_date) ? '--' : fn:trim(publicity_date)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">File Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-30" data-short-content="true">${empty fn:trim(file_number) ? '--' : fn:trim(file_number)}</div>
                              </div>
                              <div class="col-md-3 col-sm-6">
                                <div class="small text-muted">Deed Number</div>
                                <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-30" data-short-content="true">${empty fn:trim(deed_number) ? '--' : fn:trim(deed_number)}</div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="tab-pane fade" id="flv-location" role="tabpanel">
                    <div class="card border">
                      <div class="card-header bg-light border-0 py-3">
                        <h6 class="mb-0"><i class="fas fa-globe-africa me-2"></i>Location and registration details</h6>
                      </div>
                      <div class="card-body">
                        <div class="row g-3">
                          <div class="col-sm-6">
                            <div class="small text-muted">Region</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-31" data-short-content="true">${empty fn:trim(region) ? '--' : fn:trim(region)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">District</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-32" data-short-content="true">${empty fn:trim(district) ? '--' : fn:trim(district)}</div>
                          </div>
                          <div class="col-12">
                            <div class="small text-muted">Locality</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-33" data-short-content="true">${empty fn:trim(locality) ? '--' : fn:trim(locality)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Size of Land</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-34" data-short-content="true">${empty fn:trim(size_of_land) ? '--' : fn:trim(size_of_land)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">GLPIN</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-35" data-short-content="true">${empty fn:trim(glpin) ? '--' : fn:trim(glpin)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Registration District</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-36" data-short-content="true">${empty fn:trim(registration_district_number) ? '--' : fn:trim(registration_district_number)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Registration Section</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-37" data-short-content="true">${empty fn:trim(registration_section_number) ? '--' : fn:trim(registration_section_number)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Registration Block</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-38" data-short-content="true">${empty fn:trim(registration_block_number) ? '--' : fn:trim(registration_block_number)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Created Date</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-39" data-short-content="true">${empty fn:trim(created_date) ? '--' : fn:trim(created_date)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Modified Date</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-40" data-short-content="true">${empty fn:trim(modified_date) ? '--' : fn:trim(modified_date)}</div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="tab-pane fade" id="flv-financial" role="tabpanel">
                    <div class="card border">
                      <div class="card-header bg-light border-0 py-3">
                        <h6 class="mb-0"><i class="fas fa-money-bill-wave me-2"></i>Financial review</h6>
                      </div>
                      <div class="card-body">
                        <div class="row g-3">
                          <div class="col-12">
                            <div class="small text-muted">Assessed Value</div>
                            <div class="h4 text-primary mb-0" data-short-hydrate="final_lrd_vetting-41" data-short-content="true">${empty fn:trim(assessed_value) ? '--' : fn:trim(assessed_value)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Stamp Duty Payable</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-42" data-short-content="true">${empty fn:trim(stamp_duty_payable) ? '--' : fn:trim(stamp_duty_payable)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Consideration in Document</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-43" data-short-content="true">${empty fn:trim(consideration_fee) ? '--' : fn:trim(consideration_fee)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Consideration Currency</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-44" data-short-content="true">${empty fn:trim(consideration_fee_currency) ? '--' : fn:trim(consideration_fee_currency)}</div>
                          </div>
                          <div class="col-sm-6">
                            <div class="small text-muted">Adopted Currency Rate</div>
                            <div class="fw-semibold" data-short-hydrate="final_lrd_vetting-45" data-short-content="true">${empty fn:trim(consideration_fee_adopted_rate) ? '--' : fn:trim(consideration_fee_adopted_rate)}</div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <div class="tab-pane fade" id="flv-map" role="tabpanel">
                    <div class="card border">
                      <div class="card-header bg-light border-0 py-3">
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                          <h6 class="mb-0"><i class="fas fa-map me-2"></i>Map visualization</h6>
                          <div class="btn-group" role="group">
                            <button type="button" class="btn btn-primary btn-sm" id="lc_btn_visualise_wkt_flv">
                              <i class="fas fa-map me-1"></i>
                              Visualise
                            </button>
                            <button type="button" class="btn btn-outline-primary btn-sm" id="lc_btn_visualise_search_flv">
                              <i class="fas fa-search me-1"></i>
                              Search
                            </button>
                            <button type="button" class="btn btn-outline-secondary btn-sm final-lrd-open-parcel-view">
                              <i class="fas fa-expand me-1"></i>
                              Full View
                            </button>
                          </div>
                        </div>
                      </div>
                      <div class="card-body">
                        <div class="mb-3">
                          <label for="lc_bl_wkt_polygon_flv" class="form-label fw-semibold">WKT Polygon</label>
                          <div class="input-group">
                            <input class="form-control" id="lc_bl_wkt_polygon_flv" name="lc_bl_wkt_polygon_flv" type="text" value="${fn:escapeXml(parcel_wkt)}" placeholder="WKT polygon coordinates" data-short-hydrate="final_lrd_vetting-46" data-short-attributes="value" data-short-control="true">
                            <button class="btn btn-outline-secondary" type="button" id="btn_copy_wkt_flv" onclick="copyWktToClipboard('lc_bl_wkt_polygon_flv')">
                              <i class="fas fa-copy"></i>
                            </button>
                          </div>
                        </div>

                        <div class="d-flex flex-wrap gap-2 align-items-center mb-3">
                          <div class="d-flex align-items-center me-3">
                            <label class="me-2 mb-0">Scale:</label>
                            <div class="input-group input-group-sm me-2" style="width: 120px;">
                              <input class="form-control form-control-sm" id="lc_scale_value_e_flv" name="lc_scale_value_e_flv" type="text" placeholder="Custom scale">
                            </div>
                            <select class="form-select form-select-sm" name="lc_scale_value_flv" id="lc_scale_value_flv" style="width: 120px;">
                              <option value="500">1:500</option>
                              <option value="1107">1:1,107</option>
                              <option value="1250">1:1,250</option>
                              <option value="2140">1:2,140</option>
                              <option value="2215">1:2,215</option>
                              <option value="2500">1:2,500</option>
                              <option value="2670">1:2,670</option>
                              <option value="2825">1:2,825</option>
                              <option value="5000" selected>1:5,000</option>
                              <option value="10000">1:10,000</option>
                              <option value="15000">1:15,000</option>
                              <option value="20000">1:20,000</option>
                            </select>
                          </div>

                          <div class="d-flex align-items-center">
                            <div class="form-check me-2">
                              <input class="form-check-input" type="checkbox" checked id="lc_lockmapscale_flv">
                              <label class="form-check-label small mb-0" for="lc_lockmapscale_flv">
                                Lock Scale
                              </label>
                            </div>
                            <button type="button" class="btn btn-outline-primary btn-sm" id="lc_btn_scale_zoom_flv">
                              <i class="fas fa-search"></i>
                            </button>
                          </div>

                          <div class="ms-auto btn-group" role="group">
                            <button type="button" class="btn btn-outline-secondary btn-sm" id="btn_zoom_full_flv">
                              <i class="fas fa-expand"></i>
                            </button>
                            <button type="button" class="btn btn-outline-secondary btn-sm" id="btn_zoom_out_flv">
                              <i class="fas fa-search-minus"></i>
                            </button>
                            <button type="button" class="btn btn-outline-secondary btn-sm" id="btn_zoom_in_flv">
                              <i class="fas fa-search-plus"></i>
                            </button>
                          </div>
                        </div>

                        <div class="mt-3 w-100">
                          <div id="lc-map__flv"></div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>

                <div class="d-grid mt-4">
                  <button type="button" id="btn_confirm_registration_transaction_flv"
                          class="btn btn-success btn-lg py-3 d-none">
                    <i class="fas fa-check-circle me-2"></i>
                    Confirm Registration Transaction
                  </button>
                </div>
              </div>
            </div>

            <div class="card final-vetting-card mt-4">
                  <div class="card-header bg-white border-0 pb-0 px-4 pt-4">
                    <div class="final-vetting-section-title">
                      <i class="fas fa-folder-open text-primary me-2"></i>
                      Supporting documents
                    </div>
                    <div class="final-vetting-subtle small mt-1">Load application and public documents directly inside the final vetting workspace.</div>
                  </div>
                  <div class="card-body p-4 pt-3">
                    <div class="_gated_workflow_documents"></div>
                  </div>
                </div>
            </div>
          </div>

          <div class="col-12 col-xl-6">
            <div class="final-vetting-column-inner">
            <div class="row g-4">
              <div class="col-12">
                <div class="card final-vetting-card">
                  <div class="card-header bg-white border-0 px-4 pt-4 pb-0">
                    <div class="d-flex align-items-start justify-content-between gap-3 flex-wrap">
                      <div>
                        <div class="final-vetting-section-title">
                          <i class="fas fa-file-alt text-primary me-2"></i>
                          Register: Description of Land
                        </div>
                        <div class="final-vetting-subtle small mt-1">Keep the official land description updated before generating the final register.</div>
                      </div>
                      <span class="badge bg-light text-primary border border-primary">Stage 2</span>
                    </div>
                  </div>
                  <div class="card-body p-4">
                    <div class="mb-3">
                      <label for="lc_description_of_land_lrd_flv" class="form-label fw-semibold">Land Description</label>
                      <textarea id="lc_description_of_land_lrd_flv" name="lc_description_of_land_lrd_flv" class="form-control" rows="5" required data-short-hydrate="final_lrd_vetting-47" data-short-content="true" data-short-control="true">${smd_region}</textarea>
                      <div class="form-text">Complete description of the land as it appears in the register.</div>
                    </div>
                    <div class="row g-3">
                      <div class="col-md-5">
                        <button type="button" id="lc_btn_save_register_description_flv" class="btn btn-primary w-100 py-3">
                          <i class="fas fa-save me-2"></i>
                          Save Register Description
                        </button>
                      </div>
                      <div class="col-md-5">
                        <button type="button" id="lc_btn_activate_final_register_flv" class="btn btn-success w-100 py-3">
                          <i class="fas fa-file-export me-2"></i>
                          Generate Final Register
                        </button>
                      </div>
                       <div class="col-md-2">
                        <button type="button" id="lc_btn_activate_final_register_flv_a3" class="btn btn-success w-100 py-3">
                          <i class="fas fa-file-export me-2"></i>
                          Generate Final Register
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
              </div>


              <div class="col-12">
                <div class="card final-vetting-card">
                  <div class="card-header bg-white border-0 px-4 pt-4 pb-0">
                    <div class="d-flex align-items-start justify-content-between gap-3 flex-wrap">
                      <div>
                        <div class="final-vetting-section-title">
                          <i class="fas fa-book text-primary me-2"></i>
                          Root of title register
                        </div>
                        <div class="final-vetting-subtle small mt-1">Review or update the register sections without leaving the vetting flow.</div>
                      </div>
                      <span class="badge bg-light text-warning border border-warning">Stage 3</span>
                    </div>
                  </div>
                  <div class="card-body p-4">
                    <ul class="nav nav-pills flex-wrap mb-4 final-vetting-pill-nav" role="tablist">
                      <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="flv-proprietorship-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-proprietorship" type="button" role="tab">
                          Proprietorship <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-48" data-short-content="true">${fn:length(lrd_proprietorship_section)}</span>
                        </button>
                      </li>
                      <li class="nav-item" role="presentation">
                        <button class="nav-link" id="flv-memorial-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-memorial" type="button" role="tab">
                          Memorials <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-49" data-short-content="true">${fn:length(lrd_memorials_section)}</span>
                        </button>
                      </li>
                      <li class="nav-item" role="presentation">
                        <button class="nav-link" id="flv-reservation-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-reservation" type="button" role="tab">
                          Reservations <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-50" data-short-content="true">${fn:length(lrd_reservation_section)}</span>
                        </button>
                      </li>
                      <li class="nav-item" role="presentation">
                        <button class="nav-link" id="flv-encumbrance-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-encumbrance" type="button" role="tab">
                          Encumbrances <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-51" data-short-content="true">${fn:length(lrd_encumbrances_section)}</span>
                        </button>
                      </li>
                      <li class="nav-item" role="presentation">
                        <button class="nav-link" id="flv-valuation-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-valuation" type="button" role="tab">
                          Valuation <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-52" data-short-content="true">${fn:length(lrd_valuation_section)}</span>
                        </button>
                      </li>
                      <li class="nav-item" role="presentation">
                        <button class="nav-link" id="flv-certificate-tab" data-bs-toggle="tab"
                                data-bs-target="#flv-certificate" type="button" role="tab">
                          Certificate <span class="badge bg-primary ms-1" data-short-hydrate="final_lrd_vetting-53" data-short-content="true">${fn:length(lrd_certificate_section)}</span>
                        </button>
                      </li>
                    </ul>

                    <div class="tab-content">
                      <div class="tab-pane fade show active" id="flv-proprietorship" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-primary bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-primary"><i class="fas fa-user-tie me-2"></i>Proprietorship Details</h6>
                              <button type="button" class="btn btn-primary btn-sm newProprietorshipModal">
                                <i class="fas fa-plus me-1"></i>Add Proprietor
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_proprietorship_details_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Registered No.</th>
                                    <th>Proprietors</th>
                                    <th>Date of Instrument</th>
                                    <th>Nature of Instrument</th>
                                    <th>Date of Registration</th>
                                    <th>Parties</th>
                                    <th>Price Paid</th>
                                    <th>Term</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-54" data-short-content="true">
                                  <c:forEach items="${lrd_proprietorship_section}" var="proprietorship_section">
                                    <tr>
                                      <td><span class="badge bg-info bg-opacity-10 text-info">${fn:escapeXml(proprietorship_section.ps_registration_number)}</span></td>
                                      <td>${fn:escapeXml(proprietorship_section.ps_proprietor)}</td>
                                      <td>${fn:escapeXml(proprietorship_section.ps_date_of_instrument)}</td>
                                      <td><span class="badge bg-secondary">${fn:escapeXml(proprietorship_section.ps_nature_of_instrument)}</span></td>
                                      <td>${fn:escapeXml(proprietorship_section.ps_date_of_registration)}</td>
                                      <td>
                                        <div class="small">
                                          <div><strong>From:</strong> ${fn:escapeXml(proprietorship_section.ps_transferor)}</div>
                                          <div><strong>To:</strong> ${fn:escapeXml(proprietorship_section.ps_transferee)}</div>
                                        </div>
                                      </td>
                                      <td>${fn:escapeXml(proprietorship_section.ps_price_paid)}</td>
                                      <td>${fn:escapeXml(proprietorship_section.ps_term)}</td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-primary btn-sm me-1 editProprietorshipModal ${proprietorship_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-target-id="${fn:escapeXml(proprietorship_section.ps_id)}"
                                                  data-ps_id="${fn:escapeXml(proprietorship_section.ps_id)}"
                                                  data-ps_case_number="${fn:escapeXml(proprietorship_section.ps_case_number)}"
                                                  data-ps_registration_number="${fn:escapeXml(proprietorship_section.ps_registration_number)}"
                                                  data-ps_proprietor="${fn:escapeXml(proprietorship_section.ps_proprietor)}"
                                                  data-ps_date_of_instrument="${fn:escapeXml(proprietorship_section.ps_date_of_instrument)}"
                                                  data-ps_nature_of_instrument="${fn:escapeXml(proprietorship_section.ps_nature_of_instrument)}"
                                                  data-ps_date_of_registration="${fn:escapeXml(proprietorship_section.ps_date_of_registration)}"
                                                  data-ps_transferor="${fn:escapeXml(proprietorship_section.ps_transferor)}"
                                                  data-ps_transferee="${fn:escapeXml(proprietorship_section.ps_transferee)}"
                                                  data-ps_price_paid="${fn:escapeXml(proprietorship_section.ps_price_paid)}"
                                                  data-ps_remarks="${fn:escapeXml(proprietorship_section.ps_remarks)}"
                                                  data-ps_signature="${fn:escapeXml(proprietorship_section.ps_signature)}"
                                                  data-ps_term="${fn:escapeXml(proprietorship_section.ps_term)}">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteProprietorshipModal ${proprietorship_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-ps_id="${fn:escapeXml(proprietorship_section.ps_id)}"
                                                  data-ps_case_number="${fn:escapeXml(proprietorship_section.ps_case_number)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="tab-pane fade" id="flv-memorial" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-danger bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-danger"><i class="fas fa-file-signature me-2"></i>Memorial Details</h6>
                              <button type="button" class="btn btn-danger btn-sm newMemorialsModal">
                                <i class="fas fa-plus me-1"></i>Add Memorial
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_memorial_details_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Registered No</th>
                                    <th>Memorials</th>
                                    <th>Date of Instrument</th>
                                    <th>Date of Registration</th>
                                    <th>Entry No</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-55" data-short-content="true">
                                  <c:forEach items="${lrd_memorials_section}" var="memorials_section">
                                    <tr>
                                      <td><span class="badge bg-danger bg-opacity-10 text-danger">${fn:escapeXml(memorials_section.m_registered_no)}</span></td>
                                      <td>${fn:escapeXml(memorials_section.m_memorials)}</td>
                                      <td>${fn:escapeXml(memorials_section.m_date_of_instrument)}</td>
                                      <td>${fn:escapeXml(memorials_section.m_date_of_registration)}</td>
                                      <td><span class="badge bg-secondary">${fn:escapeXml(memorials_section.m_entry_number)}</span></td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-danger btn-sm me-1 editMemorialsModal ${memorials_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-target-id="${fn:escapeXml(memorials_section.mid)}"
                                                  data-mid="${fn:escapeXml(memorials_section.mid)}"
                                                  data-m_case_number="${fn:escapeXml(memorials_section.m_case_number)}"
                                                  data-m_registered_no="${fn:escapeXml(memorials_section.m_registered_no)}"
                                                  data-m_memorials="${fn:escapeXml(memorials_section.m_memorials)}"
                                                  data-m_date_of_registration="${fn:escapeXml(memorials_section.m_date_of_registration)}"
                                                  data-m_date_of_instrument="${fn:escapeXml(memorials_section.m_date_of_instrument)}"
                                                  data-m_back="${fn:escapeXml(memorials_section.m_back)}"
                                                  data-m_remarks="${fn:escapeXml(memorials_section.m_remarks)}"
                                                  data-m_entry_number="${fn:escapeXml(memorials_section.m_entry_number)}">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteMemorialsModal ${memorials_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-target-id="${fn:escapeXml(memorials_section.mid)}"
                                                  data-mid="${fn:escapeXml(memorials_section.mid)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="tab-pane fade" id="flv-reservation" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-success bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-success"><i class="fas fa-flag me-2"></i>Reservation Details</h6>
                              <button type="button" class="btn btn-success btn-sm newReservationModal">
                                <i class="fas fa-plus me-1"></i>Add Reservation
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_reservation_details_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Reservation Description</th>
                                    <th>Created By</th>
                                    <th>Created On</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-56" data-short-content="true">
                                  <c:forEach items="${lrd_reservation_section}" var="reservation_section">
                                    <tr>
                                      <td>${fn:escapeXml(reservation_section.reservation_description)}</td>
                                      <td>${fn:escapeXml(reservation_section.modified_by)}</td>
                                      <td>${fn:escapeXml(reservation_section.created_date)}</td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-success btn-sm me-1 editReservationModal ${reservation_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-rs_id="${fn:escapeXml(reservation_section.rs_id)}"
                                                  data-rs_reservation_description="${fn:escapeXml(reservation_section.reservation_description)}"
                                                  data-rs_case_number="${fn:escapeXml(reservation_section.case_number)}">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteReservationModal ${reservation_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-rs_id="${fn:escapeXml(reservation_section.rs_id)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="tab-pane fade" id="flv-encumbrance" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-warning bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-warning"><i class="fas fa-lock me-2"></i>Encumbrance Details</h6>
                              <button type="button" class="btn btn-warning btn-sm newEncumberancesModal">
                                <i class="fas fa-plus me-1"></i>Add Encumbrance
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_registration_encumbrance_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Registered Number</th>
                                    <th>Date of Instrument</th>
                                    <th>Date of Registration</th>
                                    <th>Memorials</th>
                                    <th>Entry No.</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-57" data-short-content="true">
                                  <c:forEach items="${lrd_encumbrances_section}" var="lrd_encumbrances_section_row">
                                    <tr>
                                      <td><span class="badge bg-warning bg-opacity-10 text-warning">${fn:escapeXml(lrd_encumbrances_section_row.es_registered_number)}</span></td>
                                      <td>${fn:escapeXml(lrd_encumbrances_section_row.es_date_of_instrument)}</td>
                                      <td>${fn:escapeXml(lrd_encumbrances_section_row.es_date_of_registration)}</td>
                                      <td>${fn:escapeXml(lrd_encumbrances_section_row.es_memorials)}</td>
                                      <td><span class="badge bg-secondary">${fn:escapeXml(lrd_encumbrances_section_row.es_entry_number)}</span></td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-warning btn-sm me-1 editEncumberancesModal ${lrd_encumbrances_section_row.approval_status == 1 ? 'd-none' : ''}"
                                                  data-es_id="${fn:escapeXml(lrd_encumbrances_section_row.es_id)}"
                                                  data-es_case_number="${fn:escapeXml(lrd_encumbrances_section_row.es_case_number)}"
                                                  data-es_registered_number="${fn:escapeXml(lrd_encumbrances_section_row.es_registered_number)}"
                                                  data-es_date_of_registration="${fn:escapeXml(lrd_encumbrances_section_row.es_date_of_registration)}"
                                                  data-es_date_of_instrument="${fn:escapeXml(lrd_encumbrances_section_row.es_date_of_instrument)}"
                                                  data-es_back="${fn:escapeXml(lrd_encumbrances_section_row.es_back)}"
                                                  data-es_forward="${fn:escapeXml(lrd_encumbrances_section_row.es_forward)}"
                                                  data-es_remarks="${fn:escapeXml(lrd_encumbrances_section_row.es_remarks)}"
                                                  data-es_memorials="${fn:escapeXml(lrd_encumbrances_section_row.es_memorials)}"
                                                  data-es_signature="${fn:escapeXml(lrd_encumbrances_section_row.es_signature)}"
                                                  data-es_entry_number="${fn:escapeXml(lrd_encumbrances_section_row.es_entry_number)}"
                                                  data-es_action_on_form_encumbrances="edit">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteEncumberancesModal ${lrd_encumbrances_section_row.approval_status == 1 ? 'd-none' : ''}"
                                                  data-es_id="${fn:escapeXml(lrd_encumbrances_section_row.es_id)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="tab-pane fade" id="flv-valuation" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-danger bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-danger"><i class="fas fa-money-bill-wave me-2"></i>Valuation Details</h6>
                              <button type="button" class="btn btn-danger btn-sm newValuationModal">
                                <i class="fas fa-plus me-1"></i>Add Valuation
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_valuation_details_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Date of Valuation</th>
                                    <th class="text-end">Amount (GHS)</th>
                                    <th>Remarks</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-58" data-short-content="true">
                                  <c:forEach items="${lrd_valuation_section}" var="valuation_section">
                                    <tr>
                                      <td>${fn:escapeXml(valuation_section.vs_date_of_valuation)}</td>
                                      <td class="text-end text-success">${fn:escapeXml(valuation_section.vs_amount)}</td>
                                      <td>${fn:escapeXml(valuation_section.vs_remarks)}</td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-danger btn-sm me-1 editValuationModal ${valuation_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-vs_id="${fn:escapeXml(valuation_section.vs_id)}"
                                                  data-case_number="${fn:escapeXml(valuation_section.case_number)}"
                                                  data-vs_date_of_valuation="${fn:escapeXml(valuation_section.vs_date_of_valuation)}"
                                                  data-vs_amount="${fn:escapeXml(valuation_section.vs_amount)}"
                                                  data-vs_remarks="${fn:escapeXml(valuation_section.vs_remarks)}"
                                                  data-es_action_on_form_encumbrances="edit">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteValuationModal ${valuation_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-vs_id="${fn:escapeXml(valuation_section.vs_id)}"
                                                  data-case_number="${fn:escapeXml(valuation_section.case_number)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div class="tab-pane fade" id="flv-certificate" role="tabpanel">
                        <div class="card border">
                          <div class="card-header bg-info bg-opacity-10 border-0">
                            <div class="d-flex justify-content-between align-items-center gap-3 flex-wrap">
                              <h6 class="mb-0 text-info"><i class="fas fa-certificate me-2"></i>Certificate Details</h6>
                              <button type="button" class="btn btn-info btn-sm newCertificateModal">
                                <i class="fas fa-plus me-1"></i>Add Certificate
                              </button>
                            </div>
                          </div>
                          <div class="card-body p-0">
                            <div class="table-responsive final-vetting-scroll">
                              <table class="table table-hover table-sm mb-0" id="flv_lrd_certificate_details_dataTable">
                                <thead class="table-light">
                                  <tr>
                                    <th>Date of Issue</th>
                                    <th>To Whom Issued</th>
                                    <th>Serial Number</th>
                                    <th>Official Notes</th>
                                    <th class="text-center">Action</th>
                                  </tr>
                                </thead>
                                <tbody data-short-hydrate="final_lrd_vetting-59" data-short-content="true">
                                  <c:forEach items="${lrd_certificate_section}" var="certificate_section">
                                    <tr>
                                      <td>${fn:escapeXml(certificate_section.cs_date_of_registration)}</td>
                                      <td>${fn:escapeXml(certificate_section.cs_to_whom_issued)}</td>
                                      <td>${fn:escapeXml(certificate_section.cs_serial_number)}</td>
                                      <td>${fn:escapeXml(certificate_section.cs_official_notes)}</td>
                                      <td class="text-center">
                                        <div class="d-flex justify-content-center">
                                          <button class="btn btn-outline-info btn-sm me-1 editCertificateModal ${certificate_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-cs_id="${fn:escapeXml(certificate_section.cs_id)}"
                                                  data-cs_case_number="${fn:escapeXml(certificate_section.case_number)}"
                                                  data-cs_date_of_registration="${fn:escapeXml(certificate_section.cs_date_of_registration)}"
                                                  data-cs_to_whom_issued="${fn:escapeXml(certificate_section.cs_to_whom_issued)}"
                                                  data-cs_serial_number="${fn:escapeXml(certificate_section.cs_serial_number)}"
                                                  data-cs_official_notes="${fn:escapeXml(certificate_section.cs_official_notes)}">
                                            <i class="fas fa-edit"></i>
                                          </button>
                                          <button class="btn btn-danger btn-sm deleteCertificateModal ${certificate_section.approval_status == 1 ? 'd-none' : ''}"
                                                  data-cs_id="${fn:escapeXml(certificate_section.cs_id)}"
                                                  data-cs_case_number="${fn:escapeXml(certificate_section.case_number)}"
                                                  data-cs_date_of_registration="${fn:escapeXml(certificate_section.cs_date_of_registration)}"
                                                  data-cs_to_whom_issued="${fn:escapeXml(certificate_section.cs_to_whom_issued)}"
                                                  data-cs_serial_number="${fn:escapeXml(certificate_section.cs_serial_number)}"
                                                  data-cs_official_notes="${fn:escapeXml(certificate_section.cs_official_notes)}">
                                            <i class="fas fa-trash"></i>
                                          </button>
                                        </div>
                                      </td>
                                    </tr>
                                  </c:forEach>
                                </tbody>
                              </table>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div class="col-12">
                <div class="card final-vetting-card">
                  <div class="card-header bg-white border-0 px-4 pt-4 pb-0">
                    <div class="d-flex align-items-start justify-content-between gap-3 flex-wrap">
                      <div>
                        <div class="final-vetting-section-title">
                          <i class="fas fa-file-signature text-primary me-2"></i>
                          Certificate composition
                        </div>
                        <div class="final-vetting-subtle small mt-1">Update certificate details, review the content and generate the final certificate from the same workspace.</div>
                      </div>
                      <span class="badge bg-light text-success border border-success">Stage 4</span>
                    </div>
                  </div>
                  <div class="card-body p-4">
                    <div class="row g-4">
                      <div class="col-12 col-lg-4">
                        <div class="card border h-100">
                          <div class="card-header bg-primary bg-opacity-10 border-0">
                            <h6 class="mb-0 text-primary"><i class="fas fa-cogs me-2"></i>Certificate configuration</h6>
                          </div>
                          <div class="card-body">
                            <div class="mb-3">
                              <label for="lc_txt_type_of_certificate_flv" class="form-label fw-semibold">Certificate Type</label>
                              <select name="lc_txt_type_of_certificate_flv" id="lc_txt_type_of_certificate_flv" class="form-select" data-short-hydrate="select-_gated_workflow_modal_3-1" data-short-control="true">
                                <option value="${fn:escapeXml(certificate_type == 'Individual' ? '' : certificate_type)}" data-short-hydrate="final_lrd_vetting-60" data-short-content="true" data-short-attributes="value">
                                  ${certificate_type == 'Individual' ? '-- Select Certificate Type --' : certificate_type}
                                </option>
                                <option value="Provisional Certificate">Provisional Certificate</option>
                                <option value="Land Certificate">Land Certificate</option>
                                <option value="Substituted Certificate">Substituted Certificate</option>
                              </select>
                            </div>
                            <div class="mb-3">
                              <label for="lc_txt_certificate_number_flv" class="form-label fw-semibold">Certificate Number</label>
                              <input type="text" class="form-control" id="lc_txt_certificate_number_flv" value="${fn:escapeXml(certificate_number)}" data-short-hydrate="final_lrd_vetting-61" data-short-attributes="value" data-short-control="true">
                            </div>
                            <!-- <div class="alert alert-info bg-info bg-opacity-10 border-info mb-0">
                              <div class="small">
                                <strong>Tip:</strong> Use <em>Compose Template</em> to generate a base draft, then review the text before saving or generating the certificate.
                              </div>
                            </div> -->
                            <button type="button" id="btn_save_lrd_certificate_update_details_flv"
                                    class="btn btn-primary w-100 mt-3">
                              <i class="fas fa-save me-2"></i>
                              Update Certificate Details
                            </button>
                          </div>
                        </div>
                      </div>

                      <div class="col-12 col-lg-8">
                        <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                          <div>
                            <div class="fw-semibold">Certificate Content</div>
                            <div class="small text-muted">Review the generated content and keep the final wording here.</div>
                          </div>
                          <!-- <button type="button" class="btn btn-outline-danger" id="btn_compose_certificate_template_flv">
                            <i class="fas fa-edit me-2"></i>
                            Compose Template
                          </button> -->
                        </div>
                        <div class="final-vetting-editor">
                          <div id="lc_search_report_summary_details_flv" data-short-hydrate="final_lrd_vetting-62" data-short-content="true">${remark_or_comment}</div>
                        </div>
                        <div class="row g-3 mt-1">
                          <div class="col-md-6">
                            <button type="button" id="lc_btn_save_search_report_flv"
                                    class="btn btn-outline-primary w-100 py-3">
                              <i class="fas fa-cloud-upload-alt me-2"></i>
                              Save Certificate
                            </button>
                          </div>
                          <div class="col-md-6">
                            <button type="button" id="lc_btn_activate_final_certificate_flv"
                                    class="btn btn-success w-100 py-3">
                              <i class="fas fa-file-pdf me-2"></i>
                              Generate Certificate
                            </button>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

            </div>
            </div>
          </div>
        </div>
      </div>

      <div class="modal-footer bg-white border-0 px-4 px-lg-5 pb-4 pt-0">
        <div class="d-flex flex-column flex-lg-row gap-3 justify-content-between align-items-lg-center w-100">
          <div class="small text-muted">
            Existing modals remain available. This workspace only adds a consolidated final-review flow.
          </div>
          <div class="d-flex gap-2 flex-wrap">
            <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
              <i class="fas fa-times me-2"></i>
              Close Workspace
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'upload_signed_certificate_and_register'}">
<div class="modal fade modal-blur effect-scale" id="upload_signed_certificate_and_register" tabindex="-1"
	role="dialog" aria-labelledby="upload_signed_search_report_label" aria-hidden="true"
 data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="upload_signed_search_report_label">
                    <i class="fas fa-file-signature me-2"></i>
                    Upload Signed Certificate & Register
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				<!-- Description Section -->
				<!-- <div class="alert alert-success bg-success bg-opacity-10 border-success mb-4">
					<div class="d-flex">
						<i class="fas fa-info-circle fa-lg me-3 mt-1 text-success"></i>
						<div>
							<h6 class="alert-heading mb-2">About Signed Report Upload</h6>
							<p class="mb-2">Upload the final signed search report here. Once uploaded, this document will be attached to the applicant's public record and become part of the official case documentation.</p>
						</div>
					</div>
				</div> -->
				
				<!-- Upload Information Banner -->
				<div class="alert alert-warning bg-warning bg-opacity-10 border-warning mb-4">
					<div class="d-flex align-items-center">
						<i class="fas fa-exclamation-triangle fa-lg me-3 text-warning"></i>
						<div>
							<strong>Important:</strong> This action will upload the final signed certificate and registr to the application document. Please ensure you have the correct signed version before proceeding.
						</div>
					</div>
				</div>
				
				<!-- Upload Section -->
				<div class="text-center p-5 border-dashed rounded-3 bg-light" style="border: 2px dashed #ccc;">
					<i class="fas fa-cloud-upload-alt text-primary fa-4x mb-3"></i>
					<h5 class="mb-3">Upload Signed Certificate & Register</h5>
					<!-- <p class="text-muted mb-4">
						Select the final signed search report file to upload. 
						This document will be permanently attached to the applicant's public record.
					</p> -->
					
					<div class="d-grid gap-2 d-md-flex justify-content-center">
						<button type="button" id="btn_upload_signed_certificate_and_register" class="btn btn-primary btn-lg px-4">
							<i class="fas fa-upload me-2"></i> 
							<span class="fw-semibold">Upload Signed Certificate & Register</span>
						</button>
					</div>
					
					<small class="text-muted d-block mt-4">
						<i class="fas fa-exclamation-circle me-1"></i>
						Note: Once uploaded, this document will be added to the application document record and cannot be removed.
					</small>
				</div>
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-secondary"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Cancel
				</button>
				<!-- <button type="button" 
					class="btn btn-outline-primary"
					disabled>
					<i class="fas fa-upload me-2"></i>
					Upload
				</button> -->
			</div>
		</div>
	</div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'reset_certificate_number_and_indexing'}">
<div class="modal fade effect-fade modal-blur" id="reset_certificate_number_and_indexing" tabindex="-1"
     aria-labelledby="resetCertificateAndIndexingLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-md">
    <div class="modal-content border-0">
      
      <!-- Modal Header -->
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="resetCertificateAndIndexingLabel">
          <i class="fas fa-key me-2"></i>
          Reset Certificate Number and Indexing
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <!-- Modal Body -->
      <div class="modal-body">
        <div class="mb-3">
          <label for="lc_txt_type_of_reset" class="form-label fw-semibold">Reset Type</label>
          <select name="lc_txt_type_of_reset" id="lc_txt_type_of_reset" class="form-select">
            <option value="">-- Select Reset Type --</option>
            <option value="Certificate Number">Certificate Number</option>
            <option value="Volume and Folio">Volume and Folio</option>
          </select>
        </div>
        <div class="mb-3">
          <label for="lc_txt_remarks" class="form-label">
            <i class="fas fa-sticky-note me-1"></i>
            Remarks:
          </label>
          <div class="input-group">
            <span class="input-group-text">
              <i class="fas fa-file"></i>
            </span>
            <textarea type="text" class="form-control" id="lc_txt_remarks"></textarea>
          </div>
        </div>
        
        <div class="mt-4">
          <button type="button" id="lc_btn_confirm_reset_of_certificate_number_and_indexing" 
                  class="btn btn-primary w-100 py-2" 
                  value="Confirm">
            <i class="fas fa-save me-2"></i>
            Confirm
          </button>
        </div>
      </div>
      
      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
          <i class="fas fa-times me-1"></i>
          Close
        </button>
      </div>
      
    </div>
  </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'update_and_review_plan_details'}">
<div class="modal fade modal-blur effect-scale" id="update_and_review_plan_details" tabindex="-1"
    role="dialog" aria-labelledby="reviewPlanDetailsLabel" aria-hidden="true" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered modal-xl">
        <div class="modal-content border-0 shadow-lg">
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="reviewPlanDetailsLabel">
                    <i class="fas fa-search me-2"></i>Review Plan Details
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                <!-- Property Information Card -->
                <div class="card border mb-4">
                    <div class="card-header bg-light py-3">
                        <h6 class="mb-0 fw-semibold">
                            <i class="fas fa-info-circle me-2 text-danger"></i>Plan Information
                        </h6>
                    </div>
                    <div class="card-body">
                        <form>
                            <!-- Row 1 -->
                            <div class="row g-3 mb-3">
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-fingerprint me-1 text-muted"></i>GLPIN
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-id-card text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" type="text" style="cursor: not-allowed;"
                                            value="${fn:escapeXml(glpin)}" readonly data-short-hydrate="update_and_review_plan_details-1" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-drafting-compass me-1 text-muted"></i>Type of Plotting
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-map-marked-alt text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" type="text" style="cursor: not-allowed;"
                                            name="txt_lc_smd_type_of_plotting" type="text" style="cursor: not-allowed;"
                                            value="${fn:escapeXml(smd_type_of_plotting)}" readonly data-short-hydrate="update_and_review_plan_details-2" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-hashtag me-1 text-muted"></i>SMD Reference Number
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-file-signature text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" type="text" style="cursor: not-allowed;"
                                            name="txt_lc_smd_reference_number" type="text"
                                            value="${fn:escapeXml(smd_reference_number)}" readonly data-short-hydrate="update_and_review_plan_details-3" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Row 2 -->
                            <div class="row g-3 mb-3">
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-map-pin me-1 text-muted"></i>Registration District
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-city text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" style="cursor: not-allowed;" readonly
                                            name="txt_lc_registration_district_number" type="text"
                                            value="${fn:escapeXml(registration_district_number)}" data-short-hydrate="update_and_review_plan_details-4" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-th-large me-1 text-muted"></i>Section Number
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-layer-group text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" style="cursor: not-allowed;" readonly
                                            type="text" value="${fn:escapeXml(registration_section_number)}" data-short-hydrate="update_and_review_plan_details-5" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-cube me-1 text-muted"></i>Block Number
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-cubes text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light"  style="cursor: not-allowed;" readonly
                                            type="text" value="${fn:escapeXml(registration_block_number)}" data-short-hydrate="update_and_review_plan_details-6" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Row 3 -->
                            <div class="row g-3 mb-3">
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-ruler-combined me-1 text-muted"></i>Land Size
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-expand-arrows-alt text-primary"></i>
                                        </span>
                                        <input class="form-control bg-light" 
                                            type="text" style="cursor: not-allowed;" value="${fn:escapeXml(size_of_land)}" readonly data-short-hydrate="update_and_review_plan_details-7" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-map me-1 text-muted"></i>Plan Number
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-map-marked text-primary"></i>
                                        </span>
                                        <input class="form-control" id="txt_lc_plan_no_up" 
                                            type="text" value="${fn:escapeXml(plan_no)}" data-short-hydrate="update_and_review_plan_details-8" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-file-alt me-1 text-muted"></i>LTR Plan Number
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-file-contract text-primary"></i>
                                        </span>
                                        <input class="form-control" id="ltr_plan_no_up" 
                                            type="text"  value="${fn:escapeXml(ltr_plan_no)}" data-short-hydrate="update_and_review_plan_details-9" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Row 4 -->
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-map-signs me-1 text-muted"></i>Registry Map No
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-landmark text-primary"></i>
                                        </span>
                                        <input class="form-control" id="txt_lc_registry_mapref_up" 
                                            type="text"  value="${fn:escapeXml(registry_mapref)}" data-short-hydrate="update_and_review_plan_details-10" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-medium">
                                        <i class="fas fa-file-certificate me-1 text-muted"></i>CC No
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light">
                                            <i class="fas fa-certificate text-primary"></i>
                                        </span>
                                        <input class="form-control" id="txt_lc_cc_no_up" 
                                            type="text" value="${fn:escapeXml(cc_no)}" data-short-hydrate="update_and_review_plan_details-11" data-short-attributes="value" data-short-control="true">
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>Close
                </button>
                <button type="button" class="btn btn-primary" id="update_smd_plan_details">
                    <i class="fas fa-save me-1"></i>Update Details
                </button>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'deed_further_entry'}">
<div class="modal fade effect-scale modal-blur" id="deed_further_entry" tabindex="-1" aria-labelledby="deedFurtherEntryLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-fullscreen modal-dialog-scrollable">
    <div class="modal-content border-0 shadow-lg">
      <div class="modal-header bg-warning text-dark">
        <div class="d-flex align-items-center w-100">
          <div class="avatar avatar-lg bg-white text-warning rounded-circle me-3">
            <i class="bi bi-pencil-square fs-4"></i>
          </div>
          <div class="flex-grow-1">
            <h5 class="modal-title text-dark mb-1" id="deedFurtherEntryLabel">Deed Further Entry Details</h5>
            <p class="mb-0 small opacity-75">
              <i class="bi bi-info-circle me-1"></i>
              Additional deed information, reference numbers and specifications
            </p>
          </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
      </div>

      <div class="modal-body p-4">
        <div class="row" style="height: 100vh;">
          <div class="col-md-6 d-flex flex-column scrollable-col">
            <form id="frmDeedFurtherEntries_only_" novalidate>
              <div class="row g-4">
                <div class="col-lg-6">
                  <div class="mb-3">
                    <label for="dfe_job_number" class="form-label fw-semibold">
                      <i class="bi bi-file-earmark-text me-2"></i>Job Number
                    </label>
                    <input type="text" class="form-control bg-light" id="dfe_job_number" value="${fn:escapeXml(job_number)}" readonly data-short-hydrate="deed_further_entry-1" data-short-attributes="value" data-short-control="true">
                  </div>

                  <input type="hidden" id="dfe_client_name" value="${fn:escapeXml(ar_name)}" data-short-hydrate="deed_further_entry-2" data-short-attributes="value" data-short-control="true">
                  <input type="hidden" id="dfe_business_process_sub_name" value="${fn:escapeXml(business_process_sub_name)}" data-short-hydrate="deed_further_entry-3" data-short-attributes="value" data-short-control="true">

                  <div class="mb-3">
                    <label for="dfe_surveyor_number" class="form-label fw-semibold">
                      <i class="bi bi-rulers me-2"></i>Surveyors Number
                    </label>
                    <div class="input-group">
                      <span class="input-group-text bg-light"><i class="bi bi-123"></i></span>
                      <input type="text" class="form-control" id="dfe_surveyor_number" value="${fn:escapeXml(licensed_surveyor_number)}" placeholder="Enter surveyor number" data-short-hydrate="deed_further_entry-4" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_regional_number" class="form-label fw-semibold">
                      <i class="bi bi-geo-alt me-2"></i>Regional Number
                    </label>
                    <div class="input-group">
                      <span class="input-group-text bg-light"><i class="bi bi-pin-map"></i></span>
                      <input type="text" class="form-control" id="dfe_regional_number" value="${fn:escapeXml(regional_number)}" placeholder="Enter regional number" data-short-hydrate="deed_further_entry-5" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_land_size" class="form-label fw-semibold">
                      <i class="bi bi-aspect-ratio me-2"></i>Land Size
                    </label>
                    <div class="input-group">
                      <input type="text" class="form-control" id="dfe_land_size" value="${fn:escapeXml(size_of_land)}" placeholder="Enter land size" step="0.111" data-short-hydrate="deed_further_entry-6" data-short-attributes="value" data-short-control="true">
                      <span class="input-group-text bg-light">Acre</span>
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_nature_of_instrument" class="form-label fw-semibold">
                      <i class="bi bi-file-earmark me-2"></i>Nature of Instrument
                    </label>
                    <input type="text" class="form-control" id="dfe_nature_of_instrument" value="${fn:escapeXml(nature_of_instrument)}" data-short-hydrate="deed_further_entry-7" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_type_of_use" class="form-label fw-semibold">
                      <i class="bi bi-building me-2"></i>Type of Use
                    </label>
                    <input type="text" class="form-control" id="dfe_type_of_use" value="${fn:escapeXml(type_of_use)}" data-short-hydrate="deed_further_entry-8" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_type_of_interest" class="form-label fw-semibold">
                      <i class="bi bi-briefcase me-2"></i>Type of Interest
                      <span class="text-danger">*</span>
                    </label>
                    <select class="form-select" id="dfe_type_of_interest" required data-short-hydrate="select-_gated_workflow_modal_3-2" data-short-control="true">
                      <option value="">Select Type of Interest</option>
                      <option value="LEASEHOLD" ${type_of_interest=="LEASEHOLD" ? "selected" : ""}>LEASEHOLD</option>
                      <option value="FREEHOLD" ${type_of_interest=="FREEHOLD" ? "selected" : ""}>FREEHOLD</option>
                    </select>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_consideration_currency" class="form-label fw-semibold">
                      <i class="bi bi-currency-exchange me-2"></i>Consideration Currency
                      <span class="text-danger">*</span>
                    </label>
                    <select class="form-select" id="dfe_consideration_currency" required data-short-hydrate="select-_gated_workflow_modal_3-3" data-short-control="true">
                      <option value="GHS" ${consideration_fee_currency=="GHS" ? "selected":"" }>Ghana Cedis (GHS)</option>
                      <option value="USD" ${consideration_fee_currency=="USD" ? "selected":"" }>US Dollars (USD)</option>
                      <option value="GBP" ${consideration_fee_currency=="GBP" ? "selected":"" }>Pound Sterling (GBP)</option>
                      <option value="EUR" ${consideration_fee_currency=="EUR" ? "selected":"" }>Euro (EUR)</option>
                    </select>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_date_of_document" class="form-label fw-semibold">
                      <i class="bi bi-calendar-date me-2"></i>Date of Document
                      <span class="text-danger">*</span>
                    </label>
                    <input type="date" class="form-control" id="dfe_date_of_document" value="${fn:escapeXml(date_of_document)}" required data-short-hydrate="deed_further_entry-9" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_commencement_date" class="form-label fw-semibold">
                      <i class="bi bi-calendar-check me-2"></i>Commencement Date
                      <span class="text-danger">*</span>
                    </label>
                    <input type="date" class="form-control" id="dfe_commencement_date" value="${fn:escapeXml(commencement_date)}" required data-short-hydrate="deed_further_entry-10" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_publication_date" class="form-label fw-semibold">
                      <i class="bi bi-calendar-event me-2"></i>Publication Date
                    </label>
                    <input type="date" class="form-control" id="dfe_publication_date" value="${fn:escapeXml(publicity_date)}" data-short-hydrate="deed_further_entry-11" data-short-attributes="value" data-short-control="true">
                  </div>

                   <div class="mb-3">
                    <label for="dfe_publication_date" class="form-label fw-semibold">
                      <i class="bi bi-calendar-event me-2"></i>Registration Date
                    </label>
                    <input type="date" class="form-control" id="dfe_date_of_registration" value="${fn:escapeXml(date_of_registration)}" data-short-hydrate="deed_further_entry-12" data-short-attributes="value" data-short-control="true">
                  </div>
                </div>

                <div class="col-lg-6">
                  <div class="mb-3">
                    <label for="dfe_case_number" class="form-label fw-semibold">
                      <i class="bi bi-journal-text me-2"></i>Case Number
                    </label>
                    <input type="text" class="form-control bg-light" id="dfe_case_number" value="${fn:escapeXml(case_number)}" readonly data-short-hydrate="deed_further_entry-13" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="row g-2 mb-3">
                    <div class="col-md-4">
                      <label for="dfe_locality" class="form-label fw-semibold">
                        <i class="bi bi-geo me-2"></i>Locality
                      </label>
                      <input type="text" class="form-control" id="dfe_locality" value="${fn:escapeXml(locality)}" required data-short-hydrate="deed_further_entry-14" data-short-attributes="value" data-short-control="true">
                    </div>
                    <div class="col-md-4">
                      <label for="dfe_district" class="form-label fw-semibold">
                        <i class="bi bi-geo me-2"></i>District
                      </label>
                      <input type="text" class="form-control" id="dfe_district" value="${fn:escapeXml(district)}" required data-short-hydrate="deed_further_entry-15" data-short-attributes="value" data-short-control="true">
                    </div>
                    <div class="col-md-4">
                      <label for="dfe_region" class="form-label fw-semibold">
                        <i class="bi bi-geo me-2"></i>Region
                      </label>
                      <input type="text" class="form-control" id="dfe_region" value="${fn:escapeXml(region)}" required data-short-hydrate="deed_further_entry-16" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_term" class="form-label fw-semibold">
                      <i class="bi bi-clock-history me-2"></i>Term (Years)
                      <span class="text-danger">*</span>
                    </label>
                    <div class="input-group">
                      <input type="number" class="form-control" id="dfe_term" value="${fn:escapeXml(term)}" placeholder="Enter term in years" required data-short-hydrate="deed_further_entry-17" data-short-attributes="value" data-short-control="true">
                      <span class="input-group-text bg-light">Years</span>
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_renewal_term" class="form-label fw-semibold">
                      <i class="bi bi-arrow-repeat me-2"></i>Option to Renew?
                      <span class="text-danger">*</span>
                    </label>
                    <div class="form-check">
                      <input class="form-check-input" type="radio" name="dfe_renewal_term_check" id="dfe_renewal_term_yes" value="yes" ${renewal_term > 0 ? 'checked' : ''}>
                      <label class="form-check-label" for="dfe_renewal_term_yes">Yes</label>
                    </div>
                    <div class="form-check">
                      <input class="form-check-input" type="radio" name="dfe_renewal_term_check" id="dfe_renewal_term_no" value="no" ${renewal_term < 1 ? 'checked' : ''}>
                      <label class="form-check-label" for="dfe_renewal_term_no">No</label>
                    </div>
                    <div id="dfe_renewal_term_div" class="mt-2 ${renewal_term < 1 ? 'd-none' : ''}">
                      <label for="dfe_renewal_term" class="form-label fw-semibold">
                        <i class="bi bi-arrow-repeat me-2"></i>Renewal Term (Years)
                        <span class="text-danger">*</span>
                      </label>
                      <input type="text" class="form-control" id="dfe_renewal_term" value="${fn:escapeXml(renewal_term)}" required data-short-hydrate="deed_further_entry-18" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <input type="hidden" class="form-control" id="dfe_family_name" placeholder="Stool/Family Name">
                  <input type="hidden" class="form-control" id="dfe_grantor_family">

                  <div class="mb-3">
                    <label for="dfe_extent" class="form-label fw-semibold">
                      <i class="bi bi-arrows-angle-expand me-2"></i>Extent (Land Size)
                      <span class="text-danger">*</span>
                    </label>
                    <div class="input-group">
                      <button class="btn btn-secondary" id="convert_acres_to_extent_deed">
                        <i class="bi bi-arrow-repeat me-2"></i>Load Extent
                      </button>
                      <input type="text" class="form-control bg-light" id="dfe_extent" value="${fn:escapeXml(extent)}" required readonly data-short-hydrate="deed_further_entry-19" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_consideration_fee" class="form-label fw-semibold">
                      <i class="bi bi-cash-coin me-2"></i>Consideration Fee
                      <span class="text-danger">*</span>
                    </label>
                    <div class="input-group">
                      <span class="input-group-text bg-light" id="dfe_currencySymbol" data-short-hydrate="deed_further_entry-20" data-short-content="true">
                        ${empty fn:trim(consideration_fee_currency) ? 'GHS' : fn:trim(consideration_fee_currency)}
                      </span>
                      <input type="number" class="form-control" id="dfe_consideration_fee" value="${fn:escapeXml(consideration_fee)}" placeholder="Enter amount" step="0.01" required data-short-hydrate="deed_further_entry-21" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_annual_rent" class="form-label fw-semibold">
                      <i class="bi bi-cash-stack me-2"></i>Annual Rent
                      <span class="text-danger">*</span>
                    </label>
                    <div class="input-group">
                      <span class="input-group-text bg-light">GHS</span>
                      <input type="number" class="form-control" id="dfe_annual_rent" value="${fn:escapeXml(annual_rent)}" placeholder="Enter annual rent" step="0.01" required data-short-hydrate="deed_further_entry-22" data-short-attributes="value" data-short-control="true">
                    </div>
                  </div>

                  <div class="mb-3">
                    <label for="dfe_transaction_number" class="form-label fw-semibold">
                      <i class="bi bi-receipt me-2"></i>Transaction Number
                    </label>
                    <input type="text" class="form-control bg-light" id="dfe_transaction_number" value="${fn:escapeXml(transaction_number)}" readonly data-short-hydrate="deed_further_entry-23" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_serial_number" class="form-label fw-semibold">
                      <i class="bi bi-upc-scan me-2"></i>Serial Number
                    </label>
                    <input type="text" class="form-control" id="dfe_serial_number" value="${fn:escapeXml(ls_number)}" placeholder="Enter serial number" data-short-hydrate="deed_further_entry-24" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_deed_number" class="form-label fw-semibold">
                      <i class="bi bi-file-earmark-ruled me-2"></i>Deed Number
                    </label>
                    <input type="text" class="form-control" id="dfe_deed_number" value="${fn:escapeXml(deed_number)}" placeholder="Enter deed number" data-short-hydrate="deed_further_entry-25" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_file_number" class="form-label fw-semibold">
                      <i class="bi bi-folder2-open me-2"></i>File Number
                    </label>
                    <input type="text" class="form-control" id="dfe_file_number" value="${fn:escapeXml(file_number)}" placeholder="Enter file number" data-short-hydrate="deed_further_entry-26" data-short-attributes="value" data-short-control="true">
                  </div>

                  <div class="mb-3">
                    <label for="dfe_property_number" class="form-label fw-semibold">
                      <i class="bi bi-folder2-open me-2"></i>Property Number
                    </label>
                    <input type="text" class="form-control" id="dfe_property_number" value="${fn:escapeXml(property_number)}" placeholder="Enter property number" data-short-hydrate="deed_further_entry-27" data-short-attributes="value" data-short-control="true">
                  </div>
                </div>
              </div>

              <hr class="my-4">
              <div id="deed-alert-display-space" class="mb-4"></div>

              <div class="d-flex justify-content-between align-items-center">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                  <i class="bi bi-x-circle me-2"></i>Close
                </button>
                <button type="submit" id="btnAddDeedFurtherDetails" class="btn btn-warning text-dark">
                  <i class="bi bi-check-circle me-2"></i>Save Changes
                </button>
              </div>
            </form>
          </div>
          <div class="col-md-6 d-flex flex-column scrollable-col">
            <div class="_gated_workflow_documents"></div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'deed_check_polygon'}">
<div class="modal fade effect-scale modal-blur map-modal" id="deed_check_polygon" tabindex="-1" aria-labelledby="deedCheckPolygonLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-xl modal-dialog-scrollable">
    <div class="modal-content border-0 shadow-lg">
      <div class="modal-header bg-danger text-white">
        <div class="d-flex align-items-center w-100">
          <div class="avatar avatar-lg bg-white text-danger rounded-circle me-3">
            <i class="bi bi-pentagon fs-4"></i>
          </div>
          <div class="flex-grow-1">
            <h5 class="modal-title text-white mb-1" id="deedCheckPolygonLabel">Check Polygon</h5>
            <p class="mb-0 small opacity-75">
              <i class="bi bi-info-circle me-1"></i>
              Review the WKT polygon and view it on the map
            </p>
          </div>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
      </div>

      <div class="modal-body p-4">
        <div class="card border mb-4">
          <div class="card-header bg-light">
            <h6 class="mb-0 fw-semibold">
              <i class="bi bi-polygon me-2"></i>WKT Polygon Data
            </h6>
          </div>
          <div class="card-body">
            <label for="deed_check_wkt_polygon" class="form-label fw-semibold">
              <i class="bi bi-code-slash me-2"></i>WKT Polygon
            </label>
            <div class="input-group">
              <textarea class="form-control font-monospace" id="deed_check_wkt_polygon" rows="4" placeholder="POLYGON((...))" readonly style="cursor: not-allowed;" data-short-hydrate="deed_check_polygon-1" data-short-content="true" data-short-control="true">${parcel_wkt}</textarea>
              <button class="btn btn-outline-secondary" type="button" onclick="copyWktToClipboard('deed_check_wkt_polygon')" data-bs-toggle="tooltip" data-bs-placement="top" title="Copy to clipboard">
                <i class="bi bi-clipboard"></i>
              </button>
            </div>
            <div class="form-text">
              <i class="bi bi-info-circle me-1"></i>
              This is the current parcel polygon for the loaded deed application.
            </div>
          </div>
        </div>

        <div class="card border mb-4">
          <div class="card-header bg-light">
            <h6 class="mb-0 fw-semibold">
              <i class="bi bi-tools me-2"></i>Map Tools
            </h6>
          </div>
          <div class="card-body">
            <div class="d-flex flex-wrap gap-2 align-items-center">
              <button type="button" class="btn btn-danger btn-sm" id="lc_btn_visualise_wkt">
                <i class="bi bi-eye me-1"></i> View WKT
              </button>
              <button type="button" class="btn btn-outline-secondary btn-sm" id="deed_btn_polygon_zoom_full">
                <i class="bi bi-arrows-fullscreen me-1"></i> Fit Polygon
              </button>
              <span class="badge bg-light text-dark border ms-auto" id="deedPolygonMapStatus">
                <i class="bi bi-circle me-1"></i>Ready
              </span>
            </div>
          </div>
        </div>

        <div class="card border">
          <div class="card-header bg-light d-flex justify-content-between align-items-center">
            <h6 class="mb-0 fw-semibold">
              <i class="bi bi-globe me-2"></i>Map Preview
            </h6>
            <small class="text-muted">
              <i class="bi bi-arrows-fullscreen me-1"></i>Click and drag to navigate
            </small>
          </div>
          <div class="card-body p-0">
            <div class="map-container" id="deed-check-polygon-map" style="height: 460px;"></div>
          </div>
        </div>
      </div>

      <div class="modal-footer bg-light">
        <div class="d-flex justify-content-between w-100 align-items-center">
          <small class="text-muted">
            <i class="bi bi-shield-check me-1"></i>Verify the polygon before proceeding with deed capture
          </small>
          <div class="d-flex flex-wrap gap-2 justify-content-end">
            <button type="button" class="btn btn-primary" id="btn_send_deed_noting_request">
              <i class="ri-send-plane-line me-1"></i>Send Request
            </button>
            <c:if test="${(division == 'LRD' or division == 'PVLMD') and user_level > 1}">
              <button type="button" class="btn btn-danger d-none" id="btn_confirm_lrd_parcel_noting_deed_data_capture" data-deed-polygon-confirm="true">
                <i class="ri-checkbox-circle-line me-1"></i>Confirm Noting
              </button>
            </c:if>
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
              <i class="bi bi-x-circle me-1"></i>Close
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'schedule_adjudication_hearing'}">
<div class="modal fade modal-blur" id="schedule_adjudication_hearing" tabindex="-1" aria-labelledby="inspectionOfSiteModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header - Gradient Background -->
            <div class="modal-header bg-primary text-white border-0 py-3">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-white bg-opacity-20 py-2 px-3 me-3">
                        <i class="fas fa-clipboard-check text-primary fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white fw-bold" id="inspectionOfSiteModalLabel">
                            Schedule Adjudication Hearing
                        </h5>
                        <!-- <p class="text-white-50 small mb-0">
                             Notify applicant for land/property inspection
                        </p> -->
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                
                <!-- Case/Application Summary Card -->
                <div class="card border-0 bg-light bg-gradient mb-4">
                    <div class="card-body p-3">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <h6 class="fw-bold mb-0 text-dark">
                                <i class="fas fa-briefcase me-2 text-primary"></i>Application Details
                            </h6>
                            <span class="badge bg-warning px-3 py-2">
                                <i class="fas fa-clock me-1"></i> Pending Inspection
                            </span>
                        </div>
                        
                        <div class="row g-3 mt-2">
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-primary bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-file-invoice text-primary"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Case Number</small>
                                        <span class="fw-semibold small" id="adjudication_hearing_case_number" data-short-hydrate="schedule_adjudication_hearing-1" data-short-content="true">${case_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-info bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-briefcase text-info"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Job Number</small>
                                        <span class="fw-semibold small" id="adjudication_hearing_job_number" data-short-hydrate="schedule_adjudication_hearing-2" data-short-content="true">${job_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-success bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-user text-success"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Applicant Name</small>
                                        <span class="fw-semibold small" id="adjudication_hearing_applicant_name" data-short-hydrate="schedule_adjudication_hearing-3" data-short-content="true">${ar_name}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-warning bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-tag text-warning"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Application Type</small>
                                        <span class="fw-semibold small" id="adjudication_hearing_app_type" data-short-hydrate="schedule_adjudication_hearing-4" data-short-content="true">${business_process_sub_name}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Main Notification Form -->
                <form id="adjudicationHearingNotificationForm" method="post" class="needs-validation" novalidate>
                    
                    <!-- Notification Message Section -->
                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-white border-0 pt-3 pb-0">
                            <div class="d-flex align-items-center">
                                <div class="bg-info bg-opacity-10 p-2 rounded-circle me-2">
                                    <i class="fas fa-envelope text-info"></i>
                                </div>
                                <h6 class="fw-bold mb-0">Notification Message</h6>
                                <!-- <span class="badge bg-light text-dark ms-2 px-3 py-2">
                                    <i class="fas fa-edit me-1"></i> Customize
                                </span> -->
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold text-muted small text-uppercase">
                                        <i class="fas fa-bell me-1"></i> Notification Method
                                    </label>
                                    <div class="d-flex gap-3">
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" id="method_sms" checked>
                                            <label class="form-check-label" for="method_sms">
                                                <i class="fas fa-sms text-primary me-1"></i> SMS
                                            </label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" id="method_email" checked>
                                            <label class="form-check-label" for="method_email">
                                                <i class="fas fa-envelope text-primary me-1"></i> Email
                                            </label>
                                        </div>
                                        <!-- <div class="form-check">
                                            <input class="form-check-input" type="checkbox" id="method_letter">
                                            <label class="form-check-label" for="method_letter">
                                                <i class="fas fa-file-alt text-primary me-1"></i> Letter
                                            </label>
                                        </div> -->
                                    </div>
                                </div>
                                
                                <div class="col-md-6">
                                    <!-- <label class="form-label fw-semibold text-muted small text-uppercase">
                                        <i class="fas fa-exclamation-triangle me-1"></i> Priority Level
                                    </label>
                                    <select class="form-select" id="inspection_priority">
                                        <option value="normal" selected>Normal</option>
                                        <option value="urgent">Urgent</option>
                                        <option value="high">High Priority</option>
                                    </select> -->
                                </div>
                                
                                <div class="col-12">
                                    <label class="form-label fw-semibold text-muted small text-uppercase">
                                        <i class="fas fa-comment-dots me-1"></i> Custom Message
                                    </label>
                                    <textarea class="form-control bg-light" id="adjudication_hearing_custom_message" rows="7" 
                                              placeholder="Compose your message here..."></textarea>
                                    <div class="d-flex justify-content-between mt-1">
                                        <div class="form-text text-muted">
                                            <i class="fas fa-info-circle me-1"></i> 
                                            Maximum 500 characters
                                        </div>
                                        <span class="text-muted small" id="message_char_count">250/500</span>
                                    </div>
                                </div>
                                
                                <div class="col-12">
                                    <!-- <div class="alert alert-warning bg-warning bg-opacity-10 border-warning mb-0">
                                        <div class="d-flex">
                                            <div class="flex-shrink-0">
                                                <i class="fas fa-clock fa-fw"></i>
                                            </div>
                                            <div class="flex-grow-1 ms-2">
                                                <strong>Reminder:</strong> The applicant will be notified immediately via the selected channels. 
                                                A follow-up reminder will be sent 24 hours before the scheduled inspection.
                                            </div>
                                        </div>
                                    </div> -->
                                </div>
                            </div>
                        </div>
                    </div>
                    
                </form>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light border-0 px-4 py-3">
                <div class="d-flex flex-wrap align-items-center justify-content-between w-100 gap-2">
                    <div class="form-check mb-0">
                        <!-- <input class="form-check-input" type="checkbox" id="send_copy">
                        <label class="form-check-label small text-muted" for="send_copy">
                            Send a copy to my email
                        </label> -->
                    </div>
                    
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                            <i class="fas fa-times me-2"></i>Cancel
                        </button>
                        <!-- <button type="button" class="btn btn-outline-primary px-4" id="previewNotification">
                            <i class="fas fa-eye me-2"></i>Preview
                        </button> -->
                        <button type="submit" form="adjudicationHearingNotificationForm" class="btn btn-success px-5" id="sendAdjudicationHearingNotification">
                            <i class="fas fa-paper-plane me-2"></i>Send Notification
                            <span class="badge bg-white text-success ms-2 py-1 px-2">Now</span>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'determine_outcome_of_objection'}">
<div class="modal fade modal-blur" id="determine_outcome_of_objection" tabindex="-1" aria-labelledby="determineOutcomeModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-lg modal-dialog-centered ">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header - Gradient Background -->
            <div class="modal-header bg-primary text-white border-0 py-3">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-white bg-opacity-20 py-2 px-3 me-3">
                        <i class="fas fa-gavel text-primary fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white fw-bold" id="determineOutcomeModalLabel">
                            Determine Outcome of Objection
                        </h5>
                        <p class="text-white-50 small mb-0">
                            Review and decide on the objection case
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                
                <!-- Case/Application Summary Card -->
                <div class="card border-0 bg-light bg-gradient mb-4">
                    <div class="card-body p-3">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <h6 class="fw-bold mb-0 text-dark">
                                <i class="fas fa-briefcase me-2 text-primary"></i>Objection Details
                            </h6>
                            <span class="badge bg-warning px-3 py-2">
                                <i class="fas fa-clock me-1"></i> Pending Determination
                            </span>
                        </div>
                        
                        <div class="row g-3 mt-2">
                            <div class="col-md-4">
                                <div class="d-flex align-items-start">
                                    <div class="bg-primary bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-file-invoice text-primary"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Case Number</small>
                                        <span class="fw-semibold small" id="obj_case_number_display" data-short-hydrate="determine_outcome_of_objection-1" data-short-content="true">${case_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="d-flex align-items-start">
                                    <div class="bg-info bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-briefcase text-info"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Job Number</small>
                                        <span class="fw-semibold small" id="obj_job_number_display" data-short-hydrate="determine_outcome_of_objection-2" data-short-content="true">${job_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="d-flex align-items-start">
                                    <div class="bg-success bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-user text-success"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Applicant Name</small>
                                        <span class="fw-semibold small" id="obj_applicant_name_display" data-short-hydrate="determine_outcome_of_objection-3" data-short-content="true">${ar_name}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Outcome Selection Card -->
                <div class="card shadow-sm mb-4">
                    <!-- <div class="card-header bg-white border-0 pt-3 pb-0">
                        <div class="d-flex align-items-center">
                            <div class="bg-info bg-opacity-10 p-2 rounded-circle me-2">
                                <i class="fas fa-balance-scale text-info"></i>
                            </div>
                            <h6 class="fw-bold mb-0">Decision Outcome</h6>
                            <span class="badge bg-light text-dark ms-2 px-3 py-2">
                                <i class="fas fa-gavel me-1"></i> Select Ruling
                            </span>
                        </div>
                    </div> -->
                    <div class="card-body">
                        <div class="row">
                            <div class="col-12">
                                <label class="form-label fw-semibold text-muted small text-uppercase mb-3">
                                    <!-- <i class="fas fa-legal me-1"></i> -->
                                     Choose Determination
                                </label>
                                <div class="d-flex gap-3 flex-wrap">
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="objection_outcome" id="outcome_upheld" value="upheld" checked>
                                        <label class="form-check-label fw-semibold" for="outcome_upheld">
                                            <!-- <span class="badge bg-success bg-opacity-10 text-primary px-3 py-2">
                                                <i class="fas fa-check-circle me-1"></i>
                                            </span> --> Objection Upheld
                                        </label>
                                    </div>
                                    <div class="form-check form-check-inline">
                                        <input class="form-check-input" type="radio" name="objection_outcome" id="outcome_not_upheld" value="not_upheld">
                                        <label class="form-check-label fw-semibold" for="outcome_not_upheld">
                                            <!-- <span class="badge bg-danger bg-opacity-10 text-danger px-3 py-2">
                                                <i class="fas fa-times-circle me-1"></i>
                                            </span> -->  Objection Not Upheld
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Dynamic Forms Container -->
                <div id="dynamic_form_container">
                    <!-- Objection Upheld Form (Initially Visible) -->
                    <div id="form_upheld_container" class="card shadow-sm mb-4">
                        <div class="card-header bg-white border-0 pt-3 pb-0">
                            <div class="d-flex align-items-center">
                                <div class="bg-success bg-opacity-10 p-2 rounded-circle me-2">
                                    <i class="fas fa-trophy text-success"></i>
                                </div>
                                <h6 class="fw-bold mb-0 text-primary">Objection Upheld Details</h6>
                                <span class="badge bg-success text-white ms-2 px-3 py-2">Approved</span>
                            </div>
                        </div>
                        <div class="card-body">
                            <form id="form_objection_upheld">
                                <input id="action_on_form_upheld" type="hidden" value="upheld">
                                <input id="obj_id_upheld" name="obj_id" type="hidden" value="${fn:escapeXml(userid)}" data-short-hydrate="determine_outcome_of_objection-4" data-short-attributes="value" data-short-control="true">
                                
                                <div class="row g-3">
                                    <div class="col-lg-6 col-md-6 col-sm-12">
                                        <div class="form-group mb-3">
                                            <label for="upheld_reasons" class="form-label fw-semibold">
                                                <i class="fas fa-exclamation-triangle me-1 text-primary"></i>Reasons for Upheld <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_reasons" id="upheld_reasons" class="form-control" rows="3" required placeholder="Provide detailed reasons for upholding the objection"></textarea>
                                        </div>
                                        <div class="form-group mb-3">
                                            <label for="upheld_remarks" class="form-label fw-semibold">
                                                <i class="fas fa-comment me-1 text-primary"></i>Notify Applicant of Suspension <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_remarks" id="notification_suspension" class="form-control" rows="3" required placeholder="Provide detailed reasons for suspending the application"></textarea>
                                        </div>
                                        <!-- <div class="form-group mb-3">
                                            <label for="upheld_status" class="form-label fw-semibold">
                                                <i class="fas fa-toggle-on me-1 text-primary"></i>Status
                                            </label>
                                            <select name="obj_status" id="upheld_status" class="form-select" required>
                                                <option value="true">Active</option>
                                                <option value="false">Inactive</option>
                                            </select>
                                        </div> -->
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-12">
                                        <div class="form-group mb-3">
                                            <label for="upheld_remarks" class="form-label fw-semibold">
                                                <i class="fas fa-comment me-1 text-primary"></i>Remarks <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_remarks" id="upheld_remarks" class="form-control" rows="3" required placeholder="Additional remarks or recommendations"></textarea>
                                        </div>
                                        <div class="form-group mb-3">
                                            <label for="upheld_reasons" class="form-label fw-semibold">
                                                <i class="fas fa-exclamation-triangle me-1 text-primary"></i>Advise Objector to Submit Document <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_reasons" id="advise_objector" class="form-control" rows="3" required placeholder="Provide detailed advise for the objector to submit the required document"></textarea>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <div class="alert alert-success bg-success bg-opacity-10 border-success">
                                            <div class="d-flex text-primary">
                                                <div class="flex-shrink-0">
                                                    <i class="fas fa-info-circle fa-fw"></i>
                                                </div>
                                                <div class="flex-grow-1 ms-2">
                                                    <strong>Note:</strong> Upholding this objection means the objector's claims are valid. The application will be rejected, and appropriate actions will be taken.
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                    
                    <!-- Objection Not Upheld Form (Initially Hidden) -->
                    <div id="form_not_upheld_container" class="card shadow-sm mb-4" style="display: none;">
                        <div class="card-header bg-white border-0 pt-3 pb-0">
                            <div class="d-flex align-items-center">
                                <div class="bg-danger bg-opacity-10 p-2 rounded-circle me-2">
                                    <i class="fas fa-ban text-danger"></i>
                                </div>
                                <h6 class="fw-bold mb-0 text-danger">Objection Not Upheld Details</h6>
                                <span class="badge bg-danger text-white ms-2 px-3 py-2">Rejected</span>
                            </div>
                        </div>
                        <div class="card-body">
                            <form id="form_objection_not_upheld">
                                <input id="action_on_form_not_upheld" type="hidden" value="not_upheld">
                                <input id="obj_id_not_upheld" name="obj_id" type="hidden" value="${fn:escapeXml(userid)}" data-short-hydrate="determine_outcome_of_objection-5" data-short-attributes="value" data-short-control="true">
                                
                                <div class="row g-3">
                                    <div class="col-lg-6 col-md-6 col-sm-12">
                                        <div class="form-group mb-3">
                                            <label for="not_upheld_reasons" class="form-label fw-semibold">
                                                <i class="fas fa-exclamation-triangle me-1 text-danger"></i>Reasons for Not Upheld <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_reasons" id="not_upheld_reasons" class="form-control" rows="3" required placeholder="Provide detailed reasons for not upholding the objection"></textarea>
                                        </div>
                                        <div class="form-group mb-3">
                                            <label for="not_upheld_remarks" class="form-label fw-semibold">
                                                <i class="fas fa-exclamation-circle me-1 text-danger"></i>Notify Objector of Rejection <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_remarks" id="notification_rejection" class="form-control" rows="3" required placeholder="Provide detailed reasons for rejecting the objection"></textarea>
                                        </div>
                                        <!-- <div class="form-group mb-3">
                                            <label for="not_upheld_status" class="form-label fw-semibold">
                                                <i class="fas fa-toggle-on me-1 text-danger"></i>Status
                                            </label>
                                            <select name="obj_status" id="not_upheld_status" class="form-select" required>
                                                <option value="true">Active</option>
                                                <option value="false">Inactive</option>
                                            </select>
                                        </div> -->
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-12">
                                        <div class="form-group mb-3">
                                            <label for="not_upheld_remarks" class="form-label fw-semibold">
                                                <i class="fas fa-comment me-1 text-danger"></i>Remarks <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_remarks" id="not_upheld_remarks" class="form-control" rows="3" required placeholder="Additional remarks or recommendations"></textarea>
                                        </div>
                                        <div class="form-group mb-3">
                                            <label for="not_upheld_remarks" class="form-label fw-semibold">
                                                <i class="fas fa-comment me-1 text-danger"></i>Notify Applicant <span class="text-danger">*</span>
                                            </label>
                                            <textarea name="obj_remarks" id="notification_rejection" class="form-control" rows="3" required placeholder="Provide detailed reasons for rejecting the objection"></textarea>
                                        </div>
                                    </div>
                                    <div class="col-12">
                                        <div class="alert alert-warning bg-warning bg-opacity-10 border-warning">
                                            <div class="d-flex">
                                                <div class="flex-shrink-0">
                                                    <i class="fas fa-info-circle fa-fw"></i>
                                                </div>
                                                <div class="flex-grow-1 ms-2">
                                                    <strong>Note:</strong> Not upholding this objection means the objector's claims are invalid. The application will proceed, and appropriate notifications will be sent.
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light border-0 px-4 py-3">
                <div class="d-flex flex-wrap align-items-center justify-content-end w-100 gap-2">
                    <!-- <div class="form-check mb-0">
                        <input class="form-check-input" type="checkbox" id="notify_parties">
                        <label class="form-check-label small text-muted" for="notify_parties">
                            <i class="fas fa-bell me-1"></i> Notify all parties of outcome
                        </label>
                    </div> -->
                    
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                            <i class="fas fa-times me-2"></i>Cancel
                        </button>
                        <!-- <button type="button" class="btn btn-primary px-4" id="previewOutcome">
                            <i class="fas fa-eye me-2"></i>Preview Decision
                        </button> -->
                        <button type="submit" class="btn btn-success px-5" id="submitOutcomeDecision">
                            <i class="fas fa-check-circle me-2"></i>Submit Decision
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'delink_jobs_mother_from_baby'}">
<div class="modal fade modal-blur" id="delink_jobs_mother_from_baby" tabindex="-1" aria-labelledby="delinkMotherBabyModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header - Gradient Background -->
            <div class="modal-header bg-danger text-white border-0 py-3">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-white bg-opacity-20 py-2 px-3 me-3">
                        <i class="fas fa-unlink text-danger fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white fw-bold" id="delinkMotherBabyModalLabel">
                            Delink Mother from Baby
                        </h5>
                        <p class="text-white-50 small mb-0">
                            Disassociate relationship between jobs
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                
                <!-- Warning Alert -->
                <div class="alert alert-danger bg-danger bg-opacity-10 border-danger mb-4">
                    <div class="d-flex">
                        <div class="flex-shrink-0">
                            <i class="fas fa-exclamation-triangle fa-fw fs-4"></i>
                        </div>
                        <div class="flex-grow-1 ms-2">
                            <strong class="text-danger">Warning!</strong>
                            <p class="mb-0 small">Delinking will remove the relationship between mother and baby job. This action can be undone by relinking them later.</p>
                        </div>
                    </div>
                </div>
                
                <!-- Main Form -->
                <form id="delinkJobsForm" method="post" class="needs-validation" novalidate>
                    
                    <!-- Baby Job Details Card -->
                    <div class="card shadow-sm mb-4 border-0">
                        <div class="card-header bg-white border-0 pt-3 pb-0">
                            <div class="d-flex align-items-center">
                                <h6 class="fw-bold mb-0">Baby Job Details</h6>
                                <span class="badge bg-warning text-dark ms-2 px-3 py-2">Child Application</span>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-12">
                                    <label for="baby_job_number" class="form-label fw-semibold">
                                        <i class="fas fa-briefcase me-1 text-warning"></i>Job Number
                                        <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0">
                                            <i class="fas fa-hashtag text-muted"></i>
                                        </span>
                                        <input type="text" class="form-control bg-light" id="baby_job_number" 
                                               name="baby_job_number" value="${fn:escapeXml(job_number)}" placeholder="Enter baby job number"
                                               required readonly autocomplete="off" style="cursor: not-allowed;" data-short-hydrate="delink_jobs_mother_from_baby-1" data-short-attributes="value" data-short-control="true">
                                    </div>
                                    <!-- <div class="form-text text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Enter the job number of the baby/child application
                                    </div> -->
                                </div>
                                
                                <div class="col-12">
                                    <label class="form-label fw-semibold">
                                        <i class="fas fa-info-circle me-1 text-warning"></i>Current Mother Information
                                    </label>
                                    <div class="bg-light p-3 rounded-3">
                                        <!-- <div class="d-flex justify-content-between align-items-center mb-2"> -->
                                            <!-- <span class="small text-muted">Linked Mother Job:</span> -->

                                            <div class="table-responsive">
                                              <table class="table table-sm table-hover w-100" width="100%">
                                                  <thead>
                                                      <tr>
                                                          <th>Job Number</th>
                                                          <th>Case Number</th>
                                                          <th>Type of Relationship</th>
                                                          <th>Date</th>
                                                          <th>Action</th>
                                                      </tr>
                                                  </thead>
                                                  <tbody data-short-hydrate="delink_jobs_mother_from_baby-2" data-short-content="true">
                                                      <c:forEach items="${mother_to_child_link_list}" var="mother_to_child_link_row">
                                                          <tr>
                                                          
                                                              <td>${fn:escapeXml(mother_to_child_link_row.job_number)}</td>
                                                              <td>${fn:escapeXml(mother_to_child_link_row.mc_case_number)}</td>
                                                              <td>${fn:escapeXml(mother_to_child_link_row.mc_type_of_relationship)}</td>
                                                              <td>${fn:escapeXml(mother_to_child_link_row.created_date)}</td>
                                                              <td>
                                                                  <c:choose>
                                                                      <c:when test="${not empty business_process_sub_name and fn:containsIgnoreCase(business_process_sub_name, 'deed')}">
                                                                          <button type="button"  
                                                                              data-job_number="${fn:escapeXml(mother_to_child_link_row.mc_job_number)}"
                                                                              data-case_number="${fn:escapeXml(mother_to_child_link_row.mc_case_number)}"
                                                                              data-transaction_number="${fn:escapeXml(mother_to_child_link_row.mc_transaction_number)}"
                                                                              class="btn btn-sm btn-warning btn-view-mother-Child-details-deed"
                                                                          >
                                                                              <i class="fas fa-eye"></i>
                                                                          </button> 
                                                                      </c:when>

                                                                      <c:otherwise>
                                                                          <button type="button"  
                                                                              data-job_number="${fn:escapeXml(mother_to_child_link_row.mc_job_number)}"
                                                                              data-case_number="${fn:escapeXml(mother_to_child_link_row.mc_case_number)}"
                                                                              data-transaction_number="${fn:escapeXml(mother_to_child_link_row.mc_transaction_number)}"
                                                                              class="btn btn-sm btn-warning btn-view-mother-Child-details"
                                                                          >
                                                                              <i class="fas fa-eye"></i>
                                                                          </button> 
                                                                      </c:otherwise>
                                                                  </c:choose>
                                                              </td>
                                                          </tr>
                                                      </c:forEach>
                                                  </tbody>
                                              </table>
                                          </div>
                                        <!-- </div> -->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Mother Job Details Card -->
                    <div class="card shadow-sm mb-4 border-0">
                        <div class="card-header bg-white border-0 pt-3 pb-0">
                            <div class="d-flex align-items-center">
                                <h6 class="fw-bold mb-0">Mother Job Details</h6>
                                <span class="badge bg-primary text-white ms-2 px-3 py-2">Parent Application</span>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-12">
                                    <label for="mother_job_number" class="form-label fw-semibold">
                                        <i class="fas fa-briefcase me-1 text-primary"></i>Job Number
                                        <span class="text-danger">*</span>
                                    </label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0">
                                            <i class="fas fa-hashtag text-muted"></i>
                                        </span>
                                        <input type="text" class="form-control" id="mother_job_number" 
                                               name="mother_job_number" placeholder="Enter mother job number" 
                                               required autocomplete="off">
                                    </div>
                                    <div class="form-text text-muted">
                                        <i class="fas fa-info-circle me-1"></i>
                                        Enter the job number of the mother/parent application
                                    </div>
                                </div>
                                
                                <!-- <div class="col-12">
                                    <label class="form-label fw-semibold">
                                        <i class="fas fa-children me-1 text-primary"></i>Associated Baby Jobs
                                    </label>
                                    <div class="bg-light p-3 rounded-3" style="max-height: 150px; overflow-y: auto;">
                                        <div class="text-muted text-center" id="associated_babies_list">
                                            <i class="fas fa-spinner fa-spin me-2"></i>Enter mother job to view associated babies
                                        </div>
                                    </div>
                                </div> -->
                            </div>
                        </div>
                    </div>
                    
                    <!-- Confirmation Section -->
                    <!-- <div class="card border-0 bg-light">
                        <div class="card-body">
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="confirm_delink" required>
                                <label class="form-check-label fw-semibold" for="confirm_delink">
                                    I confirm that I want to delink this mother from baby job
                                </label>
                            </div>
                        </div>
                    </div> -->
                </form>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light border-0 px-4 py-3">
                <div class="d-flex flex-wrap align-items-center justify-content-end w-100 gap-2">
                    <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                        <i class="fas fa-times me-2"></i>Cancel
                    </button>
                    <button type="button" class="btn btn-danger px-5" id="confirmDelinkBtn" >
                        <i class="fas fa-unlink me-2"></i>Delink Jobs
                        <span class="badge bg-white text-danger ms-2 py-1 px-2">Confirm</span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'confirm_notation_of_objection'}">
<div class="modal fade modal-blur effect-scale" id="confirm_notation_of_objection" tabindex="-1" aria-labelledby="lrd_initial_approvalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-fullscreen modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white">
                <div class="d-flex align-items-center w-100">
                    <h5 class="modal-title text-white" id="lrd_initial_approvalLabel">
                        <i class="fas fa-user-tie me-2"></i>
                        Confirmation Notation of Objection
                    </h5>
                    <div class="ms-auto">
                        <c:if test="${(division == 'LRD' or division == 'PVLMD') and user_level > 1}">
                            <button type="button" class="btn btn-danger" id="btn_confirm_notation_of_objection">
                                <i class="ri-checkbox-circle-line me-1"></i>Confirm Noting
                            </button>
                        </c:if>
                    </div>
                    
                </div>
                <button type="button" class="btn btn-light btn-close-white ms-2" data-bs-dismiss="modal" aria-label="Close"><i class="ri-close-line me-1"></i></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body">
                <div class="row g-4" style="height: 100vh;">
                    
                    <!-- Left Column -->
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        <div class="card border">
                            <div class="card-header bg-light py-2">
                                <h6 class="mb-0">
                                    <i class="fas fa-sticky-note me-2"></i>
                                    Records Information
                                </h6>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover table-sm mb-0" id="lrd_notes_dataTable">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Records Info.</th>
                                                <th>Entered By</th>
                                                <th>Entered Date</th>
                                                <th>Division</th>
                                                <th class="text-center">Action</th>
                                            </tr>
                                        </thead>
                                        <tbody data-short-hydrate="confirm_notation_of_objection-1" data-short-content="true">
                                            <c:forEach items="${application_notes}" var="application_notes_row">
                                            <tr class="${application_notes_row.an_status == false ? 'table-danger' : ''}" 
                                                ${application_notes_row.an_status == false ? "data-bs-toggle='tooltip' data-bs-placement='top' title='Note has been disabled'" : ""}>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-comment text-muted me-2"></i>
                                                        <span class="text-truncate" style="max-width: 200px;">
                                                            ${fn:escapeXml(application_notes_row.an_description)}
                                                        </span>
                                                        ${application_notes_row.an_status == false ? 
                                                            '<span class="badge bg-danger ms-2">Disabled</span>' : ''}
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-user-circle text-muted me-2"></i>
                                                        <span>${fn:escapeXml(application_notes_row.created_by)}</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-calendar-alt text-muted me-2"></i>
                                                        <span>${fn:escapeXml(application_notes_row.created_date)}</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-secondary bg-opacity-10 text-dark">
                                                        ${fn:escapeXml(application_notes_row.division)}
                                                    </span>
                                                </td>
                                                <td class="text-center">
                                                    <button class="btn ${application_notes_row.an_status == false ? 'btn-outline-dark' : 'btn-outline-primary'} btn-sm open-view-notes" 
                                                            data-target-id="${fn:escapeXml(application_notes_row.an_id)}"
                                                            data-an_description="${fn:escapeXml(application_notes_row.an_description)}"
                                                            data-created_by="${fn:escapeXml(application_notes_row.created_by)}"
                                                            data-created_date="${fn:escapeXml(application_notes_row.created_date)}"
                                                            data-modified_by="${fn:escapeXml(application_notes_row.created_by)}"
                                                            data-modified_date="${fn:escapeXml(application_notes_row.created_date)}"
                                                            data-division="${fn:escapeXml(application_notes_row.division)}"
                                                            data-job_number="${fn:escapeXml(application_notes_row.job_number)}"
                                                            data-case_number="${fn:escapeXml(application_notes_row.case_number)}"
                                                            ${application_notes_row.an_status == false ? "disabled" : ""}>
                                                        <i class="fas fa-eye me-1"></i>
                                                        View
                                                    </button>
                                                </td>
                                            </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="_gated_workflow_view_notes">
                            <div class="card border">
                                <div class="card-header bg-light py-2">
                                    <h6 class="mb-0">
                                        <i class="fas fa-sticky-note me-2"></i>
                                        Note Details
                                    </h6>
                                </div>
                                <div class="card-body p-0">
                                    <!-- Note details will be dynamically inserted here -->
                                    <div id="noteDetailsContainer" class="p-3">
                                        <div class="text-center text-muted py-5">
                                            <i class="fas fa-sticky-note fa-3x mb-3"></i>
                                            <p class="mb-0">Select a note to view details</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Column -->
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        
                        <div class="_gated_workflow_documents"></div>
                    </div>
                    
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'update_objection_status'}">
<div class="modal fade modal-blur" id="update_objection_status" tabindex="-1" aria-labelledby="determineOutcomeModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-lg modal-dialog-centered ">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header - Gradient Background -->
            <div class="modal-header bg-primary text-white border-0 py-3">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-white bg-opacity-20 py-2 px-3 me-3">
                        <i class="fas fa-gavel text-primary fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white fw-bold" id="determineOutcomeModalLabel">
                           Objection Details
                        </h5>
                        <p class="text-white-50 small mb-0">
                            Review and decide on the objection case
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                
                <!-- Case/Application Summary Card -->
                <div class="card border-0 bg-light bg-gradient mb-4">
                    <div class="card-body p-3">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <h6 class="fw-bold mb-0 text-dark">
                                <i class="fas fa-briefcase me-2 text-primary"></i>Application Details
                            </h6>
                        </div>
                        
                        <div class="row g-3 mt-2">

                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-primary bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-file-invoice text-primary"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Case Number</small>
                                        <span class="fw-semibold small" data-short-hydrate="update_objection_status-1" data-short-content="true">${case_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-info bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-briefcase text-info"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Job Number</small>
                                        <span class="fw-semibold small" data-short-hydrate="update_objection_status-2" data-short-content="true">${job_number}</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="d-flex align-items-start">
                                    <div class="bg-success bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-user text-success"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Applicant Name</small>
                                        <span class="fw-semibold small" data-short-hydrate="update_objection_status-3" data-short-content="true">${ar_name}</span>
                                    </div>
                                </div>
                            </div>
                          
                        </div>
                    </div>
                </div>
                
                <!-- Dynamic Forms Container -->
                <!-- Objection Upheld Form (Initially Visible) -->
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-sm table-hover">
                                <thead>
                                    <tr>
                                        <th>Objector </th>
                                        <th>Address</th>
                                        <th>Contact</th>
                                        <th>Reasons </th>
                                        <th>Remarks </th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody data-short-hydrate="update_objection_status-4" data-short-content="true">
                                      <c:forEach items="${case_objection}" var="case_objection_row">
                                        <tr>
                                            <td>${fn:escapeXml(case_objection_row.objector_name)}</td>
                                            <td>${fn:escapeXml(case_objection_row.objector_address)}</td>
                                            <td>${fn:escapeXml(case_objection_row.objector_contact)}</td>
                                            <td>${fn:escapeXml(case_objection_row.reasons)}</td>
                                            <td>${fn:escapeXml(case_objection_row.remarks)}</td>
                                            
                                            <td>
                                                    <button type="button" 
                                                    
                                                    id="editOjectionModal"  
                                                    data-target-id="${fn:escapeXml(case_objection_row.id)}"
                                                    data-objector_name= "${fn:escapeXml(case_objection_row.objector_name)}"
                                                    data-objector_address="${fn:escapeXml(case_objection_row.objector_address)}"
                                                    data-objector_contact="${fn:escapeXml(case_objection_row.objector_contact)}"
                                                    data-reasons= "${fn:escapeXml(case_objection_row.reasons)}"
                                                    data-remarks="${fn:escapeXml(case_objection_row.remarks)}"
                                                    data-status="${fn:escapeXml(case_objection_row.status)}"
                                                    data-job_number="${fn:escapeXml(case_objection_row.job_number)}"
                                                    data-case_number="${fn:escapeXml(case_objection_row.case_number)}"
                                                    class="btn btn-danger btn-sm"
                                                    >
                                                        <i class="fas fa-eye"></i>
                                                    </button> 
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light border-0 px-4 py-3">
                <div class="d-flex flex-wrap align-items-center justify-content-end w-100 gap-2">
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                            <i class="fas fa-times me-2"></i>Cancel
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'edit_objection_modal'}">
<div class="modal fade modal-blur" id="edit_objection_modal" tabindex="-1" aria-labelledby="determineOutcomeModalLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered ">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header - Gradient Background -->
            <div class="modal-header bg-primary text-white border-0 py-3">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-white bg-opacity-20 py-2 px-3 me-3">
                        <i class="fas fa-edit text-primary fa-2x"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white fw-bold" id="determineOutcomeModalLabel">
                           Update Objection Status
                        </h5>
                        <p class="text-white-50 small mb-0">
                            Review and decide on the objection case
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body p-4">
                
                <!-- Case/Application Summary Card -->
                <div class="card border-0 bg-light bg-gradient mb-4">
                    <div class="card-body p-3">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <h6 class="fw-bold mb-0 text-dark">
                                <i class="fas fa-briefcase me-2 text-primary"></i>Objection Details
                            </h6>
                        </div>
                        
                        <div class="row g-3 mt-2">
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-primary bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-file-invoice text-primary"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Case Number</small>
                                        <span class="fw-semibold small" id="obj_case_number_text"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="d-flex align-items-start">
                                    <div class="bg-info bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-briefcase text-info"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Job Number</small>
                                        <span class="fw-semibold small" id="obj_job_number_text"></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">
                                <div class="d-flex align-items-start">
                                    <div class="bg-success bg-opacity-10 rounded p-2 me-2">
                                        <i class="fas fa-user text-success"></i>
                                    </div>
                                    <div>
                                        <small class="text-muted d-block">Applicant Name</small>
                                        <span class="fw-semibold small" id="obj_objector_name_text"></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Dynamic Forms Container -->
                <!-- Objection Upheld Form (Initially Visible) -->
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <form id="">
                           <input hidden id="update_objection_id" name="update_objection_id">
                           <input hidden id="update_objection_job_number" name="update_objection_job_number">
                            <div class="row g-3">
                                <div class="col-lg-12 col-md-12 col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="upheld_remarks" class="form-label fw-semibold">
                                            Status <span class="text-danger">*</span>
                                        </label>
                                        <select class="form-control" id="update_objection_status" required>
                                            <option value="active" selected>Active</option>
                                            <option value="inactive">Inactive</option>
                                        </select>
                                    </div>
                                    <div class="form-group mb-3">
                                        <label for="upheld_remarks" class="form-label fw-semibold">
                                            Remarks <span class="text-danger">*</span>
                                        </label>
                                        <textarea name="obj_remarks" id="update_objection_remarks" class="form-control" rows="3" required placeholder="Additional remarks or recommendations"></textarea>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="alert alert-success bg-success bg-opacity-10 border-success">
                                        <div class="d-flex text-primary">
                                            <div class="flex-shrink-0">
                                                <i class="fas fa-info-circle fa-fw"></i>
                                            </div>
                                            <div class="flex-grow-1 ms-2">
                                                <strong>Note:</strong> This objection status will be reviewed by the system administrator.
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light border-0 px-4 py-3">
                <div class="d-flex flex-wrap align-items-center justify-content-end w-100 gap-2">
                    <div class="d-flex gap-2">
                        <button type="button" class="btn btn-outline-secondary px-4" data-bs-dismiss="modal">
                            <i class="fas fa-times me-2"></i>Cancel
                        </button>
                        <button type="submit" class="btn btn-success px-5" id="btn_update_objection_section">
                            <i class="fas fa-check-circle me-2"></i>Submit Decision
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>


<c:if test="${empty short_review_modal_id or short_review_modal_id == 'change_of_service'}">
<!-- Change of Service Modal - Redesigned (Bootstrap 5) -->
<div class="modal fade effect-scale modal-blur" id="change_of_service" tabindex="-1" aria-labelledby="changeOfServiceLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered modal-xl">
        <div class="modal-content border-0 shadow-lg overflow-hidden">
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white border-0 py-3 px-4">
                <div class="d-flex align-items-center">
                    <div class="avatar avatar-md bg-white text-primary rounded-circle me-3">
                        <i class="bi bi-pencil-square fs-5"></i>
                    </div>
                    <div>
                        <h5 class="modal-title text-white mb-0 fw-semibold" id="changeOfServiceLabel">
                            Change of Service
                        </h5>
                        <p class="mb-0 small opacity-75">
                            <i class="bi bi-info-circle me-1"></i>
                            Update service details
                        </p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Modal Body -->
            <div class="modal-body p-4 bg-white">
                <!-- Search Section -->
                <div class="card border-0 bg-light rounded-3 mb-4">
                    <div class="card-body p-4">
                        <h6 class="fw-semibold mb-3 text-dark">
                            <i class="fas fa-search me-2 text-primary"></i>Search Job
                        </h6>
                        <div class="row g-3">
                            <div class="col-md-8">
                                <input type="text" 
                                      class="form-control form-control-lg rounded-3 text-uppercase" 
                                      id="txt_job_number_for_adding_case_and_status" 
                                      name="txt_job_number_for_adding_case_and_status" 
                                      placeholder="Enter Job Number" readonly value="${job_number}"
                                      style="text-transform: uppercase; cursor:not-allowed" required>
                            </div>
                            <div class="col-md-4">
                                <button class="btn btn-primary btn-lg w-100 rounded-3 fw-medium" id="btn_job_number_for_change_of_job_service">
                                    <i class="fas fa-search me-2"></i>Search
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Job Details Table -->
                <div class="table-responsive mb-4 rounded-3 border">
                    <table class="table table-hover align-middle mb-0" id="tbl_job_detail_dataTable">
                        <thead class="table-light">
                            <tr>
                                <th class="fw-semibold border-0 py-3 px-4">Job Number</th>
                                <th class="fw-semibold border-0 py-3 px-4">Case Number</th>
                                <th class="fw-semibold border-0 py-3 px-4">Applicant Name</th>
                                <th class="fw-semibold border-0 py-3 px-4 text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Dynamic content -->
                        </tbody>
                    </table>
                </div>
                
                <!-- Change of Service Form -->
                <form id="frmChangeofService" method="post">
                    <div class="card rounded-3">
                        <div class="card-header bg-transparent border-0 pt-4 px-4 pb-0">
                            <h6 class="fw-semibold mb-0 text-dark">
                                <i class="fas fa-edit me-2 text-primary"></i>Service Change Details
                            </h6>
                        </div>
                        <div class="card-body p-4">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-medium small">Job Number</label>
                                    <input type="text" class="form-control bg-light" name="chs_job_number" id="chs_job_number" style="cursor:not-allowed;" readonly>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-medium small">Applicant Name</label>
                                    <input type="text" class="form-control bg-light" name="chs_ar_name" id="chs_ar_name" style="cursor:not-allowed;" readonly>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-medium small">Main Service</label>
                                    <select class="form-select" name="chs_business_process_name" id="chs_business_process_name">
                                        <option value="">Select main service...</option>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-medium small">Sub Service <span class="text-danger">*</span></label>
                                    <select class="form-select" name="chs_business_process_sub_name" id="chs_business_process_sub_name">
                                        <option value="">Select sub service...</option>
                                    </select>
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-medium small">Comment <span class="text-danger">*</span></label>
                                    <textarea class="form-control" name="chs_comment" id="chs_comment" rows="3" placeholder="Please provide details for the service change..."></textarea>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent border-0 px-4 pb-4 pt-2 d-flex justify-content-end">
                            <button class="btn btn-primary btn-lg px-5 rounded-3 fw-medium" id="btnSaveChangeOfService" style="display:none">
                                <i class="fas fa-save me-2"></i>Save Changes
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Modal Footer -->
            <!-- <div class="modal-footer bg-white border-0">
                <button type="button" class="btn btn-outline-secondary rounded-3" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle me-1"></i>Close
                </button>
            </div> -->
        </div>
    </div>
</div>
</c:if>

<!-- ============================================================
     GENERATE CONCURRENCE CERTIFICATE - DCS MODAL
     Bootstrap 5 Compatible
============================================================ -->

<div class="modal fade"
     id="generate_concurrence_certificate_dcs"
     tabindex="-1"
     aria-labelledby="generate_concurrence_certificate_dcs_label"
     aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <!-- MODAL HEADER -->
            <div class="modal-header">
                
                <h4 class="modal-title custom_align"
                    id="generate_concurrence_certificate_dcs_label">
                    Generate Concurrence Certificate
                </h4>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"
                        aria-label="Close">
                </button>

            </div>

            <!-- MODAL BODY -->
            <div class="modal-body">

                <div class="card card-body">

                    <!-- CERTIFICATE SUMMARY -->
                    <div class="row">

                        <div class="col-md-12">

                            <label for="lc_search_report_summary_details_dcs"
                                   class="form-label fw-bold">
                                Concurrence Certificate Summary
                            </label>

                            <textarea
                                id="lc_search_report_summary_details_dcs"
                                name="lc_search_report_summary_details_dcs"
                                class="form-control"
                                required
                                rows="7"
                                style="padding:15px !important; resize:vertical;">${smd_licensed_surveyor_name}</textarea>

                        </div>

                    </div>

                    <!-- ACTION BUTTONS -->
                    <div class="row mt-4">

                        <!-- SAVE CERTIFICATE -->
                        <div class="col-md-6 mb-2">

                            <button
                                type="button"
                                name="lc_btn_save_search_report_dcs"
                                id="lc_btn_save_search_report_dcs"
                                class="btn btn-secondary w-100">

                                <i class="fas fa-upload me-2"></i>
                                Save Certificate

                            </button>

                        </div>

                        <!-- GENERATE CERTIFICATE -->
                        <div class="col-md-6 mb-2">

                            <button
                                type="button"
                                name="lc_btn_activate_final_concurrence_certificate_dcs"
                                id="lc_btn_activate_final_concurrence_certificate_dcs"
                                class="btn btn-success w-100">

                                <i class="fas fa-file-alt me-2"></i>
                                Generate Certificate

                            </button>

                        </div>

                    </div>

                </div>

            </div>

            <!-- MODAL FOOTER -->
            <div class="modal-footer">

                <button type="button"
                        class="btn btn-outline-secondary"
                        data-bs-dismiss="modal">

                    <i class="fas fa-times me-2"></i>
                    Close

                </button>

            </div>

        </div>
        <!-- END MODAL CONTENT -->

    </div>
    <!-- END MODAL DIALOG -->

</div>
<!-- END DCS MODAL -->

<!-- ============================================================
     GENERATE CONCURRENCE CERTIFICATE - DCS MODAL
     Bootstrap 5 Compatible
============================================================ -->

<div class="modal fade"
     id="generate_concurrence_certificate_dcs"
     tabindex="-1"
     aria-labelledby="generate_concurrence_certificate_dcs_label"
     aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <!-- MODAL HEADER -->
            <div class="modal-header">

                <h4 class="modal-title custom_align"
                    id="generate_concurrence_certificate_dcs_label">
                    Generate Concurrence Certificate
                </h4>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"
                        aria-label="Close">
                </button>

            </div>

            <!-- MODAL BODY -->
            <div class="modal-body">

                <div class="card card-body">

                    <!-- CERTIFICATE SUMMARY -->
                    <div class="row">

                        <div class="col-md-12">

                            <label for="lc_search_report_summary_details_dcs"
                                   class="form-label fw-bold">
                                Concurrence Certificate Summary
                            </label>

                            <textarea
                                id="lc_search_report_summary_details_dcs"
                                name="lc_search_report_summary_details_dcs"
                                class="form-control"
                                required
                                rows="7"
                                style="padding:15px !important; resize:vertical;">${smd_licensed_surveyor_name}</textarea>

                        </div>

                    </div>

                    <!-- ACTION BUTTONS -->
                    <div class="row mt-4">

                        <!-- SAVE CERTIFICATE -->
                        <div class="col-md-6 mb-2">

                            <button
                                type="button"
                                name="lc_btn_save_search_report_dcs"
                                id="lc_btn_save_search_report_dcs"
                                class="btn btn-secondary w-100">

                                <i class="fas fa-upload me-2"></i>
                                Save Certificate

                            </button>

                        </div>

                        <!-- GENERATE CERTIFICATE -->
                        <div class="col-md-6 mb-2">

                            <button
                                type="button"
                                name="lc_btn_activate_final_concurrence_certificate_dcs"
                                id="lc_btn_activate_final_concurrence_certificate_dcs"
                                class="btn btn-success w-100">

                                <i class="fas fa-file-alt me-2"></i>
                                Generate Certificate

                            </button>

                        </div>

                    </div>

                </div>

            </div>

            <!-- MODAL FOOTER -->
            <div class="modal-footer">

                <button type="button"
                        class="btn btn-outline-secondary"
                        data-bs-dismiss="modal">

                    <i class="fas fa-times me-2"></i>
                    Close

                </button>

            </div>

        </div>
        <!-- END MODAL CONTENT -->

    </div>
    <!-- END MODAL DIALOG -->

</div>
<!-- END DCS MODAL -->

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'initial_estate_vetting_lease'}">
<div class="modal fade modal-blur effect-scale" id="initial_estate_vetting_lease" tabindex="-1" aria-labelledby="initial_estate_vetting_leaseLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-fullscreen modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white">
                <div class="d-flex align-items-center w-100">
                    <h5 class="modal-title text-white" id="initial_estate_vetting_leaseLabel">
                        <i class="fas fa-user-tie me-2"></i>
                        Initial Vetting - Vet Documents Against Records Verification
                    </h5>
                    <div class="ms-auto">
                        <c:if test="${(division == 'LRD' or division == 'PVLMD') and user_level > 1}">
                            <button type="button" class="btn btn-danger" id="btn_confirm_lrd_parcel_noting">
                                <i class="ri-checkbox-circle-line me-1"></i>Confirm Noting
                            </button>
                        </c:if>
                        <button type="button" class="btn btn-warning btn_send_inspection_request" 
                            data-job_number="${fn:escapeXml(job_number)}"
                            data-ar_name="${fn:escapeXml(ar_name)}"
                            data-business_process_sub_name="${fn:escapeXml(business_process_sub_name)}"
                            data-locality="${fn:escapeXml(locality)}"
                            data-bs-desc="${fn:escapeXml(babyStep.bse_description)}" data-short-hydrate="initial_estate_vetting_lease-1" data-short-attributes="data-job_number,data-ar_name,data-business_process_sub_name,data-locality,data-bs-desc">
                            <i class="ri-send-plane-line me-1"></i>Inspection Request
                        </button>
                        <c:if test="${division != 'LVD' and division != 'SMD'}">
                            <button type="button" class="btn btn-info btn_generate_planning_comments">
                                <i class="ri-file-fill me-1"></i>Planning comments
                            </button>
                        </c:if>
                    </div>
                    
                </div>
                <button type="button" class="btn btn-light btn-close-white ms-2" data-bs-dismiss="modal" aria-label="Close"><i class="ri-close-line me-1"></i></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body">
                <div class="row g-4" style="height: 100vh;">
                    
                    <!-- Left Column -->
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        <div class="card border">
                            <div class="card-header bg-light py-2">
                                <h6 class="mb-0">
                                    <i class="fas fa-sticky-note me-2"></i>
                                    Records Information
                                </h6>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover table-sm mb-0" id="lrd_notes_dataTable_4">
                                        <thead class="table-light">
                                            <tr>
                                                <th>Records Info.</th>
                                                <th>Entered By</th>
                                                <th>Entered Date</th>
                                                <th>Division</th>
                                                <th class="text-center">Action</th>
                                            </tr>
                                        </thead>
                                        <tbody data-short-hydrate="initial_estate_vetting_lease-2" data-short-content="true">
                                            <c:forEach items="${application_notes}" var="application_notes_row">
                                            <tr class="${application_notes_row.an_status == false ? 'table-danger' : ''}" 
                                                ${application_notes_row.an_status == false ? "data-bs-toggle='tooltip' data-bs-placement='top' title='Note has been disabled'" : ""}>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-comment text-muted me-2"></i>
                                                        <span class="text-truncate" style="max-width: 200px;">
                                                            ${fn:escapeXml(application_notes_row.an_description)}
                                                        </span>
                                                        ${application_notes_row.an_status == false ? 
                                                            '<span class="badge bg-danger ms-2">Disabled</span>' : ''}
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-user-circle text-muted me-2"></i>
                                                        <span>${fn:escapeXml(application_notes_row.created_by)}</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-calendar-alt text-muted me-2"></i>
                                                        <span>${fn:escapeXml(application_notes_row.created_date)}</span>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-secondary bg-opacity-10 text-dark">
                                                        ${fn:escapeXml(application_notes_row.division)}
                                                    </span>
                                                </td>
                                                <td class="text-center">
                                                    <button class="btn ${application_notes_row.an_status == false ? 'btn-outline-dark' : 'btn-outline-primary'} btn-sm open-view-notes-4" 
                                                            data-target-id="${fn:escapeXml(application_notes_row.an_id)}"
                                                            data-an_description="${fn:escapeXml(application_notes_row.an_description)}"
                                                            data-created_by="${fn:escapeXml(application_notes_row.created_by)}"
                                                            data-created_date="${fn:escapeXml(application_notes_row.created_date)}"
                                                            data-modified_by="${fn:escapeXml(application_notes_row.created_by)}"
                                                            data-modified_date="${fn:escapeXml(application_notes_row.created_date)}"
                                                            data-division="${fn:escapeXml(application_notes_row.division)}"
                                                            data-job_number="${fn:escapeXml(application_notes_row.job_number)}"
                                                            data-case_number="${fn:escapeXml(application_notes_row.case_number)}"
                                                            ${application_notes_row.an_status == false ? "disabled" : ""}>
                                                        <i class="fas fa-eye me-1"></i>
                                                        View
                                                    </button>
                                                </td>
                                            </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="_gated_workflow_view_notes">
                            <div class="card border">
                                <div class="card-header bg-light py-2">
                                    <h6 class="mb-0">
                                        <i class="fas fa-sticky-note me-2"></i>
                                        Note Details
                                    </h6>
                                </div>
                                <div class="card-body p-0">
                                    <!-- Note details will be dynamically inserted here -->
                                    <div id="noteDetailsContainer_4" class="p-3">
                                        <div class="text-center text-muted py-5">
                                            <i class="fas fa-sticky-note fa-3x mb-3"></i>
                                            <p class="mb-0">Select a note to view details</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Column -->
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        
                        <div class="_gated_workflow_documents"></div>
                    </div>
                    
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'generate_planning_comments'}">
<div class="modal fade modal-blur effect-scale" id="generate_planning_comments" tabindex="-1"
	role="dialog" aria-labelledby="generate_planning_comments_modal" aria-hidden="true"
 data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="generate_planning_comments_modal">
                    <i class="fas fa-eye me-2"></i>
                    Generate Planning Comments
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				
				<!-- Preview Action Section -->
				<div class="text-center p-4 border-dashed">
					
          <input type="text" id="ra_first_line_address" class="form-control" value="THE MUNICIPAL DIRECTOR" placeholder="Enter First Line Address, eg. THE MUNICIPAL DIRECTOR" />
          <input type="text" id="ra_second_line_address" class="form-control mt-2" value="PHYSICAL PLANNING DEPARTMENT" placeholder="Enter Second Line Address, eg. PHYSICAL PLANNING DEPARTMENT" />
          <input type="text" id="ra_third_line_address" class="form-control mt-2" value="" placeholder="Enter Third Line Address, eg. KPONE KATAMASANSO MUNICIPAL ASSEMBLY" />
          <input type="text" id="ra_fourth_line_address" class="form-control mt-2" value="" placeholder="Enter Fourth Line Address, eg. ACCRA" />
					
					<div class="d-grid gap-2 d-md-flex justify-content-center mt-4">
						<button type="button" id="btn_preview_planning_comments" class="btn w-100 btn-warning btn-lg px-4">
							<i class="fas fa-eye me-2"></i> 
							<span class="fw-semibold">View Planning Comment</span>
						</button>
					</div>
					
					<!-- <small class="text-muted d-block mt-3">
						<i class="fas fa-exclamation-circle me-1"></i>
						Note: Any unsaved changes will not appear in the preview.
					</small> -->
				</div>
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-danger"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Close Preview
				</button>
			</div>
		</div>
	</div>
</div>
 </c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'assess_statutory_fees'}">
<div class="modal fade modal-blur effect-scale" id="assess_statutory_fees" tabindex="-1"
     aria-labelledby="assessStatutoryFeesLabel" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-dialog-centered modal-xl modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">
            <div class="modal-header border-0 text-white p-4" style="background:linear-gradient(120deg,#155e49,#218466)">
                <div class="d-flex align-items-center gap-3">
                    <span class="d-inline-flex align-items-center justify-content-center rounded-3 bg-white bg-opacity-10" style="width:48px;height:48px">
                        <i class="fas fa-file-invoice-dollar text-success fs-4"></i>
                    </span>
                    <div>
                        <h5 class="modal-title mb-1 text-white" id="assessStatutoryFeesLabel">Assess Statutory Fees</h5>
                        <p class="mb-0 small text-white-50">Enter the fee components for this application</p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white ms-auto" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <div class="modal-body p-4 p-lg-5 bg-light bg-opacity-50">
                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <div class="p-3 bg-white border rounded-3 h-100">
                            <div class="small text-muted mb-1">Job Number</div>
                            <div class="fw-semibold text-dark">${empty fn:trim(job_number) ? '--' : fn:trim(job_number)}</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="p-3 bg-white border rounded-3 h-100">
                            <div class="small text-muted mb-1">Applicant</div>
                            <div class="fw-semibold text-dark">${empty fn:trim(ar_name) ? '--' : fn:trim(ar_name)}</div>
                        </div>
                    </div>
                </div>

                <form id="assessStatutoryFeesForm" autocomplete="off">
                    <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-3">
                        <div>
                            <h6 class="fw-bold mb-1">Fee breakdown</h6>
                            <p class="text-muted small mb-0">Enter each amount in Ghana cedis (GHS).</p>
                        </div>
                        <span class="badge rounded-pill px-3 py-2" style="background:#e7f3ec;color:#286648">6 fee items</span>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_premium"><i class="fas fa-gem me-2 text-success"></i>Premium</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_premium" name="premium" placeholder="0.00" value="0.00"></div>
                        </div>
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_ground_rent"><i class="fas fa-seedling me-2 text-success"></i>Ground Rent</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_ground_rent" name="ground_rent" placeholder="0.00" value="0.00"></div>
                        </div>
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_plotting_fee"><i class="fas fa-draw-polygon me-2 text-success"></i>Plotting Fee</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_plotting_fee" name="plotting_fee" placeholder="0.00" value="0.00"></div>
                        </div>
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_regularization_fee"><i class="fas fa-clipboard-check me-2 text-success"></i>Regularization Fee</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_regularization_fee" name="regularization_fee" placeholder="0.00" value="0.00"></div>
                        </div>
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_development_charge"><i class="fas fa-building me-2 text-success"></i>Development Charge</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_development_charge" name="development_charge" placeholder="0.00" value="0.00"></div>
                        </div>
                        <div class="col-md-6 col-xl-4">
                            <label class="form-label fw-semibold" for="statutory_registration_fees"><i class="fas fa-stamp me-2 text-success"></i>Registration Fees</label>
                            <div class="input-group"><span class="input-group-text bg-white">GHS</span><input type="number" min="0" step="0.01" inputmode="decimal" class="form-control statutory-fee-input" id="statutory_registration_fees" name="registration_fees" placeholder="0.00" value="0.00"></div>
                        </div>
                    </div>

                    <div class="mt-4 p-4 rounded-3 d-flex align-items-center justify-content-between flex-wrap gap-3" style="background:#eaf4ee;border:1px solid #d8e9de">
                        <div>
                            <div class="small text-muted text-uppercase fw-semibold">Total Statutory Fees</div>
                            <div class="small text-muted">Automatically calculated from the amounts above</div>
                        </div>
                        <div class="fs-3 fw-bold" style="color:#205f45">GHS <span id="statutory_fees_total">0.00</span></div>
                    </div>
                </form>
            </div>

            <div class="modal-footer bg-white border-top px-4 py-3">
                <button type="reset" form="assessStatutoryFeesForm" class="btn btn-outline-secondary"><i class="fas fa-undo me-2"></i>Reset amounts</button>
                <button type="button" class="btn btn-success px-4" data-bs-dismiss="modal"><i class="fas fa-check me-2"></i>Save</button>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'prepare_offer_letter'}">
<div class="modal fade modal-blur effect-scale" id="prepare_offer_letter" tabindex="-1"
     aria-labelledby="prepareOfferLetterLabel" aria-hidden="true" data-bs-backdrop="static"
     data-job-number="${fn:escapeXml(job_number)}"
     data-case-number="${fn:escapeXml(case_number)}"
     data-process-sub-name="${fn:escapeXml(business_process_sub_name)}"
     data-business-process-name="${fn:escapeXml(business_process_name)}">
    <div class="modal-dialog modal-fullscreen">
        <div class="modal-content border-0 shadow-lg">
            <div class="modal-header bg-primary text-white border-bottom-0">
                <div class="d-flex align-items-center gap-3">
                    <span class="d-inline-flex align-items-center justify-content-center rounded-3 bg-white bg-opacity-10" style="width:48px;height:48px">
                        <i class="fas fa-file-signature text-primary fs-4"></i>
                    </span>
                    <div>
                        <h5 class="modal-title text-white mb-1" id="prepareOfferLetterLabel">Prepare Offer Letter</h5>
                        <p class="mb-0 small opacity-75">Select the offer type and compose its letter content</p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white ms-auto" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-3 p-lg-4">
                <div class="row g-4 h-100">
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        <div class="row g-3 mb-4">
                            <div class="col-md-6"><div class="border rounded-3 p-3 h-100 bg-light"><div class="small text-muted mb-1">Job Number</div><div class="fw-semibold">${empty fn:trim(job_number) ? '--' : fn:escapeXml(fn:trim(job_number))}</div></div></div>
                            <div class="col-md-6"><div class="border rounded-3 p-3 h-100 bg-light"><div class="small text-muted mb-1">Case Number</div><div class="fw-semibold">${empty fn:trim(case_number) ? '--' : fn:escapeXml(fn:trim(case_number))}</div></div></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="offer_letter_type">Offer Letter Type <span class="text-danger">*</span></label>
                            <select class="form-select" id="offer_letter_type" required>
                                <option value="" selected disabled>-- Select offer letter type --</option>
                                <option value="Surrender &amp; Renewal of Lease">Surrender &amp; Renewal of Lease</option>
                                <option value="Renewal of Lease">Renewal of Lease</option>
                                <option value="Allocation">Allocation</option>
                                <option value="Variation of Lease">Variation of Lease</option>
                                <option value="Formal Lease">Formal Lease</option>
                            </select>
                        </div>
                        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-2">
                            <label class="form-label fw-semibold mb-0" for="offer_letter_template_content">Offer Letter Template</label>
                            <button type="button" class="btn btn-sm btn-outline-primary" id="btn_compose_offer_letter_template">
                                <i class="bi bi-pencil-square me-1"></i>Compose Template
                            </button>
                        </div>
                        <div id="offer_letter_template_content" class="bg-white" style="min-height:420px"></div>
                        <div class="form-text mt-2">Compose the offer letter content for the selected offer type.</div>
                        <div class="mt-4 d-flex justify-content-end gap-2">
                            <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Close</button>
                            <button type="button" class="btn btn-primary" id="btn_save_offer_letter_content">
                                <i class="fas fa-save me-2"></i>Save Content
                            </button>
                            <button type="button" class="btn btn-success" id="btn_generate_offer_letter">
                                <i class="fas fa-file-pdf me-2"></i>Generate Offer Letter
                            </button>
                        </div>
                    </div>
                    <div class="col-lg-6 d-flex flex-column scrollable-col">
                        <div class="_gated_workflow_documents h-100"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'review_offer_letter'}">
<div class="modal fade modal-blur effect-scale" id="review_offer_letter" tabindex="-1"
     aria-labelledby="reviewOfferLetterLabel" aria-hidden="true" data-bs-backdrop="static"
     data-job-number="${fn:escapeXml(job_number)}"
     data-case-number="${fn:escapeXml(case_number)}"
     data-process-sub-name="${fn:escapeXml(business_process_sub_name)}"
     data-business-process-name="${fn:escapeXml(business_process_name)}">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">
            <div class="modal-header text-white border-0" style="background:linear-gradient(120deg,#155e49,#218466)">
                <div class="d-flex align-items-center gap-3">
                    <span class="d-inline-flex align-items-center justify-content-center rounded-3 bg-white bg-opacity-10" style="width:46px;height:46px">
                        <i class="fas fa-file-signature fs-5 text-success"></i>
                    </span>
                    <div>
                        <h5 class="modal-title mb-1 text-white" id="reviewOfferLetterLabel">Review Offer Letter</h5>
                        <p class="mb-0 small opacity-75">Load the saved offer letter and review it as a PDF</p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white ms-auto" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <div class="row g-3 mb-4">
                    <div class="col-md-6"><div class="rounded-3 border bg-light p-3 h-100"><div class="small text-muted mb-1">Job Number</div><div class="fw-semibold">${empty fn:trim(job_number) ? '--' : fn:escapeXml(fn:trim(job_number))}</div></div></div>
                    <div class="col-md-6"><div class="rounded-3 border bg-light p-3 h-100"><div class="small text-muted mb-1">Case Number</div><div class="fw-semibold">${empty fn:trim(case_number) ? '--' : fn:escapeXml(fn:trim(case_number))}</div></div></div>
                </div>
                <p class="mb-2 text-muted">The most recently saved offer letter content for this job will be used.</p>
                <div id="review_offer_letter_status" class="small text-muted" role="status">Loading saved offer letter content…</div>
            </div>
            <div class="modal-footer border-0 bg-light px-4 py-3">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-success" id="btn_review_generate_offer_letter" disabled>
                    <i class="fas fa-file-pdf me-2"></i>Generate Offer Letter
                </button>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'rlc_consideration_and_decision'}">
<div class="modal fade modal-blur effect-scale" id="rlc_consideration_and_decision" tabindex="-1"
     aria-labelledby="rlcConsiderationAndDecisionLabel" aria-hidden="true" data-bs-backdrop="static"
     data-job-number="${fn:escapeXml(job_number)}">
    <div class="modal-dialog modal-dialog-centered modal-lg modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">
            <div class="modal-header border-0 text-white p-4" style="background:linear-gradient(120deg,#155e49,#218466)">
                <div class="d-flex align-items-center gap-3">
                    <span class="d-inline-flex align-items-center justify-content-center rounded-3 bg-white bg-opacity-10" style="width:48px;height:48px">
                        <i class="fas fa-gavel text-success fs-4"></i>
                    </span>
                    <div>
                        <h5 class="modal-title text-white mb-1" id="rlcConsiderationAndDecisionLabel">RLC Consideration and Decision</h5>
                        <p class="mb-0 small text-white-50">Meeting decision recorded for this application</p>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white ms-auto" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4 bg-light bg-opacity-50">
                <div class="row g-3 mb-3">
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Job Number</div><div class="fw-semibold" id="rlcDecisionJobNumber">${empty fn:trim(job_number) ? '--' : fn:trim(job_number)}</div></div></div>
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Decision</div><div class="fw-semibold" id="rlcDecisionStatus">--</div></div></div>
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Decision By</div><div class="fw-semibold" id="rlcDecisionMadeBy">--</div></div></div>
                    <div class="col-md-6"><div class="bg-white border rounded-3 p-3 h-100"><div class="small text-muted mb-1">Decision Date</div><div class="fw-semibold" id="rlcDecisionDate">--</div></div></div>
                </div>
                <div class="bg-white border rounded-3 p-3">
                    <div class="small text-muted fw-semibold mb-2">Decision Note</div>
                    <div class="text-dark text-break" id="rlcDecisionNote" style="white-space:pre-wrap">--</div>
                </div>
                <div class="small text-muted mt-3" id="rlcDecisionLoadStatus" role="status" aria-live="polite"></div>
            </div>
            <div class="modal-footer bg-white border-top">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal"><i class="fas fa-times me-1"></i>Close</button>
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'recommend_lease_document_rlo'}">
<div class="modal fade modal-blur effect-scale" id="recommend_lease_document_rlo" tabindex="-1"
	role="dialog" aria-labelledby="recommend_lease_document_rlo_label" aria-hidden="true"
 data-short-review-modal="true">
	<div class="modal-dialog modal-dialog-centered modal-lg">
		<div class="modal-content border-0">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="recommend_lease_document_rlo_label">
                    <i class="bi bi-file-earmark me-2"></i>
                    Recommend To RLO
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
			
			<div class="modal-body">
				
                <div class="card">
                    <div class="card-body">
                        <button class="btn btn-sm btn-primary btn_add_minutes_rh">
                            <i class="bi bi-plus"></i> Add Minutes
                        </button>
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Description</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody data-short-hydrate="recommend_execution_of_certificate_rlo-1" data-short-content="true">
                                    <c:forEach items="${application_munites}" var="application_munites_row">
                                        <tr>
                                            <td class="fs-15">${fn:escapeXml(application_munites_row.am_description)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_from_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_to_officer)}</td>
                                            <td class="fs-12">${fn:escapeXml(application_munites_row.am_activity_date)}</td>
                                            <td>
                                                <button class="btn btn-sm btn-info text-dark view-minute-btn"
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#viewMinutesModal"
                                                    data-minute-id="${fn:escapeXml(application_munites_row.am_id)}"
                                                    data-minute-description="${fn:escapeXml(application_munites_row.am_description)}"
                                                    data-minute-from="${fn:escapeXml(application_munites_row.ar_name)}"
                                                    data-minute-to="${fn:escapeXml(application_munites_row.am_to_officer)}"
                                                    data-minute-date="${fn:escapeXml(application_munites_row.am_activity_date)}"
                                                    data-minute-case-number="${fn:escapeXml(case_number)}"
                                                    data-minute-job-number="${fn:escapeXml(job_number)}"
                                                    data-minute-status="${fn:escapeXml(empty application_munites_row.status ? 'active' : application_munites_row.status)}">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
			</div>
			
			<div class="modal-footer bg-light">
				<button type="button" 
					class="btn btn-outline-danger"
					data-bs-dismiss="modal">
					<i class="fas fa-times me-2"></i>
					Close
				</button>
			</div>
		</div>
	</div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'add_application_to_rlc_meeting_list'}">
<div class="modal fade effect-scale modal-blur" id="add_application_to_rlc_meeting_list" tabindex="-1"
     aria-labelledby="add_application_to_rlc_meeting_list_label" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
    <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg">
            
            <!-- Modal Header -->
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title text-white" id="add_application_to_rlc_meeting_list_label">
                    <i class="fas fa-book me-2"></i>
                    Review Recommended Application and Add to RLC Meeting List
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <!-- Modal Body -->
            <div class="modal-body">
                <div class="accordion" id="rlcMeetingReviewAccordion">
                    <div class="accordion-item mb-2 border rounded-3 overflow-hidden">
                    <h2 class="accordion-header" id="rlcParcelAttributesHeader">
                        <button class="accordion-button fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#rlcParcelAttributesCollapse" aria-expanded="true" aria-controls="rlcParcelAttributesCollapse">
                            <i class="bi bi-geo-alt me-2 text-success"></i>Parcel Attributes
                        </button>
                    </h2>
                    <div id="rlcParcelAttributesCollapse" class="accordion-collapse collapse show" aria-labelledby="rlcParcelAttributesHeader" data-bs-parent="#rlcMeetingReviewAccordion">
                        <div class="accordion-body">
                        <div class="row g-3">
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Case Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-1" data-short-content="true">${empty fn:trim(case_number) ? '--' : fn:trim(case_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Regional Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-2" data-short-content="true">${empty fn:trim(regional_number) ? '--' : fn:trim(regional_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Locality</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-3" data-short-content="true">${empty fn:trim(locality) || locality == '0' ? '--' : fn:trim(locality)}</div>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">District</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-4" data-short-content="true">${empty fn:trim(district) ? '--' : fn:trim(district)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Region</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-5" data-short-content="true">${empty fn:trim(region) ? '--' : fn:trim(region)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Land Size (Acres)</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-6" data-short-content="true">${empty fn:trim(size_of_land) ? '--' : fn:trim(size_of_land)}</div>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">GLPIN</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-7" data-short-content="true">${empty fn:trim(glpin) ? '--' : fn:trim(glpin)}</div>
                            </div>
                        </div>
                    </div>
                    </div>
                    </div>
                
                <!-- Transaction Details Section -->
                    <div class="accordion-item mb-2 border rounded-3 overflow-hidden">
                    <h2 class="accordion-header" id="rlcTransactionDetailsHeader">
                        <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#rlcTransactionDetailsCollapse" aria-expanded="false" aria-controls="rlcTransactionDetailsCollapse">
                            <i class="bi bi-receipt me-2 text-success"></i>Transaction Details
                        </button>
                    </h2>
                    <div id="rlcTransactionDetailsCollapse" class="accordion-collapse collapse " aria-labelledby="rlcTransactionDetailsHeader" data-bs-parent="#rlcMeetingReviewAccordion">
                        <div class="accordion-body">
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Job Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-8" data-short-content="true">${empty fn:trim(job_number) ? '--' : fn:trim(job_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Case Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-9" data-short-content="true">${empty fn:trim(case_number) ? '--' : fn:trim(case_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Transaction Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-10" data-short-content="true">${empty fn:trim(transaction_number) ? '--' : fn:trim(transaction_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Applicant Name</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-11" data-short-content="true">${empty fn:trim(ar_name) ? '--' : fn:trim(ar_name)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Application Type</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-12" data-short-content="true">${empty fn:trim(business_process_sub_name) ? '--' : fn:trim(business_process_sub_name)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Nature of Instrument</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-13" data-short-content="true">${empty fn:trim(nature_of_instrument) ? '--' : fn:trim(nature_of_instrument)}</div>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Document Date</label>
                                <fmt:parseDate value="${date_of_document}" pattern="yyyy-MM-dd" var="parsedDocumentDate"/>
                                <fmt:formatDate value="${parsedDocumentDate}" pattern="dd MMM yyyy" var="formattedDocumentDate"/>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-14" data-short-content="true">${empty formattedDocumentDate ? '--' : formattedDocumentDate}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Registration Date</label>
                                <fmt:parseDate value="${date_of_registration}" pattern="yyyy-MM-dd" var="parsedRegistrationDate"/>
                                <fmt:formatDate value="${parsedRegistrationDate}" pattern="dd MMM yyyy" var="formattedRegistrationDate"/>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-15" data-short-content="true">${empty formattedRegistrationDate ? '--' : formattedRegistrationDate}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Type of Interest</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-16" data-short-content="true">${empty fn:trim(type_of_interest) ? '--' : fn:trim(type_of_interest)}</div>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Type of Use</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-17" data-short-content="true">${empty fn:trim(type_of_use) || type_of_use == '0' ? '--' : fn:trim(type_of_use)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Term</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-18" data-short-content="true">${empty fn:trim(term) || term == '0' ? '--' : fn:trim(term)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Option for Renewal</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-19" data-short-content="true">${empty fn:trim(renewal_term) || renewal_term == '0' ? '--' : fn:trim(renewal_term)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Commencement Date</label>
                                <fmt:parseDate value="${commencement_date}" pattern="yyyy-MM-dd" var="parsedCommencementDate"/>
                                <fmt:formatDate value="${parsedCommencementDate}" pattern="dd MMM yyyy" var="formattedCommencementDate"/>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-20" data-short-content="true">${empty formattedCommencementDate ? '--' : formattedCommencementDate}</div>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Assessed Value</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-21" data-short-content="true">${empty fn:trim(assessed_value) || assessed_value == '0' ? '--' : fn:trim(assessed_value)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Stamp Duty Payable</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-22" data-short-content="true">${empty fn:trim(stamp_duty_payable) || stamp_duty_payable == '0' ? '--' : fn:trim(stamp_duty_payable)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Consideration in Document</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-23" data-short-content="true">${empty fn:trim(consideration_fee) || consideration_fee == '0' ? '--' : fn:trim(consideration_fee)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Consideration Currency</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-24" data-short-content="true">${empty fn:trim(consideration_fee_currency) ? '--' : fn:trim(consideration_fee_currency)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Adopted Currency Rate</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-25" data-short-content="true">${empty fn:trim(consideration_fee_adopted_rate) || consideration_fee_adopted_rate == '0' ? '--' : fn:trim(consideration_fee_adopted_rate)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Annual Rent</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-26" data-short-content="true">${empty fn:trim(annual_rent) || consideration_fee_adopted_rate == '0' ? '--' : fn:trim(annual_rent)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Rent Review Period</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-27" data-short-content="true">${empty fn:trim(rent_review_period) || consideration_fee_adopted_rate == '0' ? '--' : fn:trim(rent_review_period)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Ground Rent</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-28" data-short-content="true">${empty fn:trim(ground_rent) || consideration_fee_adopted_rate == '0' ? '--' : fn:trim(ground_rent)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Publication Date</label>
                                <fmt:parseDate value="${publicity_date}" pattern="yyyy-MM-dd" var="parsedPublicityDate"/>
                                <fmt:formatDate value="${parsedPublicityDate}" pattern="dd MMM yyyy" var="formattedPublicityDate"/>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-29" data-short-content="true"> ${empty formattedPublicityDate ? '--' : formattedPublicityDate}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Date of Issue</label>
                                <fmt:parseDate value="${date_of_issue}" pattern="yyyy-MM-dd" var="parsedDateOfIssue"/>
                                <fmt:formatDate value="${parsedDateOfIssue}" pattern="dd MMM yyyy" var="formattedDateOfIssue"/>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-30" data-short-content="true"> ${empty formattedDateOfIssue ? '--' : formattedDateOfIssue}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">File Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-31" data-short-content="true">${empty fn:trim(file_number) ? '--' : fn:trim(file_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Serial Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-32" data-short-content="true">${empty fn:trim(ls_number) ? '--' : fn:trim(ls_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Deed Number</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-33" data-short-content="true">${empty fn:trim(deed_number) ? '--' : fn:trim(deed_number)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Extent of Land</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-34" data-short-content="true">${empty fn:trim(intended_parcel) ? '--' : fn:trim(intended_parcel)}</div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label text-muted small mb-1">Extent of Interest</label>
                                <div class="fw-medium text-dark" data-short-hydrate="transaction_details_for_deed-35" data-short-content="true">${empty fn:trim(intended_interest) ? '--' : fn:trim(intended_interest)}</div>
                            </div>
                        </div>
                    </div>
                    </div>
                    </div>

                    <div class="accordion-item mb-2 border rounded-3 overflow-hidden">
                    <h2 class="accordion-header" id="rlcPartiesHeader">
                        <button class="accordion-button collapsed fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#rlcPartiesCollapse" aria-expanded="false" aria-controls="rlcPartiesCollapse">
                            <i class="bi bi-people me-2 text-success"></i>Parties
                        </button>
                    </h2>
                    <div id="rlcPartiesCollapse" class="accordion-collapse collapse " aria-labelledby="rlcPartiesHeader" data-bs-parent="#rlcMeetingReviewAccordion">
                        <div class="accordion-body">

                        <table class="table table-hover table-sm mb-0" id="party_details_datatable">
                            <thead class="table-light">
                            <tr>
                                <th width="25%">
                                <i class="bi bi-person me-1"></i>Name
                                </th>
                                <th width="10%">
                                <i class="bi bi-gender-ambiguous me-1"></i>Sex
                                </th>
                                <th width="20%">
                                <i class="bi bi-telephone me-1"></i>Contact
                                </th>
                                <th width="20%">
                                <i class="bi bi-address me-1"></i>Address
                                </th>
                                <th width="20%">
                                <i class="bi bi-person-badge me-1"></i>Role
                                </th>
                            </tr>
                            </thead>
                            <tbody data-short-hydrate="transaction_details_for_deed-36" data-short-content="true">
                            <c:forEach items="${parties}" var="parties_row">
                                <tr>
                                <td class="align-middle">
                                    <div class="fw-semibold">${fn:escapeXml(parties_row.ar_name)}</div>
                                </td>
                                <td class="align-middle">
                                    <span class="badge ${parties_row.ar_gender == 'MALE' ? 'bg-info' : parties_row.ar_gender == 'FEMALE' ? 'bg-pink' : 'bg-secondary'}">
                                    ${parties_row.ar_gender == 'MALE' ? 'Male' : parties_row.ar_gender == 'FEMALE' ? 'Female' : 'Other'}
                                    </span>
                                </td>
                                <td class="align-middle">
                                    <div class="contact-info">
                                    <div class="d-flex align-items-center mb-1">
                                        <i class="bi bi-phone text-primary me-2"></i>
                                        <small>${empty fn:trim(parties_row.ar_cell_phone) ? '--' : fn:trim(parties_row.ar_cell_phone)}</small>
                                    </div>
                                    <c:if test="${not empty parties_row.ar_cell_phone2}">
                                        <div class="d-flex align-items-center">
                                        <i class="bi bi-telephone-plus text-secondary me-2"></i>
                                        <small>${empty fn:trim(parties_row.ar_cell_phone2) ? '--' : fn:trim(parties_row.ar_cell_phone2)}</small>
                                        </div>
                                    </c:if>
                                    </div>
                                </td>
                                 <td class="align-middle">
                                    <div class="contact-info">
                                        <div class="d-flex align-items-center mb-1">
                                            <i class="bi bi-address text-primary me-2"></i>
                                            <small>${empty fn:trim(parties_row.ar_address) ? '--' : fn:trim(parties_row.ar_address)}</small>
                                        </div>
                                    </div>
                                </td>
                                <td class="align-middle">
                                    <span class="badge ${parties_row.type_of_party == 'Grantor' ? 'bg-success' : parties_row.type_of_party == 'Applicant' ? 'bg-warning' : 'bg-info'}">
                                    ${fn:escapeXml(parties_row.type_of_party)}
                                    </span>
                                </td>
                                </tr>
                            </c:forEach>
                            
                            <!-- Empty State -->
                            <c:if test="${empty parties}">
                                <tr>
                                <td colspan="5" class="text-center py-4">
                                    <div class="text-muted">
                                    <i class="bi bi-people fs-1 mb-2 d-block"></i>
                                    <p class="mb-0">No parties added yet</p>
                                    <small>Click "Add Grantor" or "Add Applicant" to get started</small>
                                    </div>
                                </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>

                    </div>
                </div>
                    </div>
                </div>
            </div>
            
            <!-- Modal Footer -->
            <div class="modal-footer bg-light">
                <div class="d-flex justify-content-between w-100 align-items-center">
                    <div class="text-muted small">
                        <i class="fas fa-info-circle me-1"></i>
                        Transaction Management
                    </div>
                    <div class="d-flex gap-2">
                      <button class="btn btn-primary w-100 py-3" id="lc_btn_add_to_rlc_meeting_list"
                        type="button" data-case-number="${fn:escapeXml(case_number)}">
                        <div class="d-flex align-items-center justify-content-center">
                            <div class="me-3">
                                <i class="fas fa-upload fa-lg"></i>
                            </div>
                            <div class="text-start">
                                <div class="fw-medium">Add to RLC Meeting List</div>
                                <small class="d-block opacity-75">Submit for RLC meeting consideration</small>
                            </div>
                        </div>
                    </button>
                        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times me-1"></i>
                            Close
                        </button>
                    </div>
                </div>
                <input type="hidden" id="lbl_transaction_id" name="lbl_transaction_id">
            </div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'release_offer_letter_and_record_applicant'}">
<div class="modal fade effect-scale modal-blur" id="release_offer_letter_and_record_applicant" tabindex="-1" aria-labelledby="collection_details_label" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content border-0 shadow">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="collection_details_label">
          <i class="fas fa-user-check me-2"></i>
          Enter Details for Collector
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="frmSaveCollectionForOfferLetter" class="needs-validation" novalidate>
          
          <!-- Collector's Information Card -->
          <div class="card mb-4">
            <div class="card-header bg-primary bg-opacity-10 text-primary">
              <h6 class="card-title mb-0">
                <i class="fas fa-id-card me-2"></i>
                Collector's Information
              </h6>
            </div>
            <div class="card-body">
              <!-- Collected by -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-user me-1"></i>
                  Collected by:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-signature"></i>
                    </span>
                    <input type="text" 
                           class="form-control" 
                           id="col_collected_by_ol" 
                           required
                           placeholder="Enter full name of collector">
                  </div>
                  <div class="invalid-feedback">
                    Please enter the collector's name
                  </div>
                </div>
              </div>
              
              <!-- ID Type -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-id-card me-1"></i>
                  ID Type:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-passport"></i>
                    </span>
                    <select id="col_id_type_ol" 
                            class="form-select" 
                            required>
                      <option value="" selected disabled>Select ID Type</option>
                      <option value="NATIONAL ID">NATIONAL ID</option>
                      <option value="PASSPORT">PASSPORT</option>
                      <option value="DRIVERS LICENSE">DRIVERS LICENSE</option>
                      <option value="NHIS CARD">NHIS CARD</option>
                      <option value="VOTERS ID">VOTERS ID</option>
                      <option value="SSNIT ID CARD">SSNIT ID CARD</option>
                    </select>
                  </div>
                  <div class="invalid-feedback">
                    Please select an ID type
                  </div>
                </div>
              </div>
              
              <!-- ID Number -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-hashtag me-1"></i>
                  ID Number:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-fingerprint"></i>
                    </span>
                    <input type="text" 
                           class="form-control" 
                           id="col_id_number_ol" 
                           required
                           placeholder="Enter ID number">
                  </div>
                  <div class="invalid-feedback">
                    Please enter the ID number
                  </div>
                </div>
              </div>
              
              <!-- Phone Number -->
              <div class="row mb-2">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-phone me-1"></i>
                  Phone Number:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-mobile-alt"></i>
                    </span>
                    <input type="tel" 
                           class="form-control" 
                           id="col_phone_number_ol" 
                           required
                           placeholder="Enter phone number">
                  </div>
                  <div class="invalid-feedback">
                    Please enter a valid phone number
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <!-- Additional Notes -->
          <div class="mb-4">
            <label for="collectionNotes" class="form-label fw-medium">
              <i class="fas fa-sticky-note me-1"></i>
              Additional Notes (Optional):
            </label>
            <textarea class="form-control" 
                      id="collectionNotes_ol" 
                      rows="2" 
                      placeholder="Any additional information about the collection..."></textarea>
          </div>
          
          <!-- Submit Button -->
          <div class="d-grid">
            <button type="submit" class="btn btn-primary btn-lg py-3">
              <i class="fas fa-save me-2"></i>
              Save Collection Details
            </button>
          </div>
          
        </form>
      </div>
      <div class="modal-footer">
        <!-- <div class="w-100 d-flex justify-content-between"> -->
          <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times me-1"></i>
            Close
          </button>
        <!-- </div> -->
      </div>
    </div>
  </div>
</div>
</c:if>

<c:if test="${empty short_review_modal_id or short_review_modal_id == 'receive_acceptance_offer_and_record_date'}">
<div class="modal fade effect-scale modal-blur" id="receive_acceptance_offer_and_record_date" tabindex="-1" aria-labelledby="collection_details_label" aria-hidden="true" data-bs-backdrop="static" data-short-review-modal="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content border-0 shadow">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title text-white" id="collection_details_label">
          <i class="fas fa-user-check me-2"></i>
          Enter Details for Depositor
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="frmSaveCollectionForOfferLetter" class="needs-validation" novalidate>
          
          <!-- Depositor's Information Card -->
          <div class="card mb-4">
            <div class="card-header bg-primary bg-opacity-10 text-primary">
              <h6 class="card-title mb-0">
                <i class="fas fa-id-card me-2"></i>
                Depositor's Information
              </h6>
            </div>
            <div class="card-body">
              <!-- Deposited by -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-user me-1"></i>
                  Deposited by:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-signature"></i>
                    </span>
                    <input type="text" 
                           class="form-control" 
                           id="de_deposited_by_ol" 
                           required
                           placeholder="Enter full name of depositor">
                  </div>
                  <div class="invalid-feedback">
                    Please enter the depositor's name
                  </div>
                </div>
              </div>
              
              <!-- ID Type -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-id-card me-1"></i>
                  ID Type:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-passport"></i>
                    </span>
                    <select id="de_id_type_ol" 
                            class="form-select" 
                            required>
                      <option value="" selected disabled>Select ID Type</option>
                      <option value="NATIONAL ID">NATIONAL ID</option>
                      <option value="PASSPORT">PASSPORT</option>
                      <option value="DRIVERS LICENSE">DRIVERS LICENSE</option>
                      <option value="NHIS CARD">NHIS CARD</option>
                      <option value="VOTERS ID">VOTERS ID</option>
                      <option value="SSNIT ID CARD">SSNIT ID CARD</option>
                    </select>
                  </div>
                  <div class="invalid-feedback">
                    Please select an ID type
                  </div>
                </div>
              </div>
              
              <!-- ID Number -->
              <div class="row mb-3">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-hashtag me-1"></i>
                  ID Number:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-fingerprint"></i>
                    </span>
                    <input type="text" 
                           class="form-control" 
                           id="de_id_number_ol" 
                           required
                           placeholder="Enter ID number">
                  </div>
                  <div class="invalid-feedback">
                    Please enter the ID number
                  </div>
                </div>
              </div>
              
              <!-- Phone Number -->
              <div class="row mb-2">
                <label class="col-md-3 col-form-label fw-medium">
                  <i class="fas fa-phone me-1"></i>
                  Phone Number:
                </label>
                <div class="col-md-9">
                  <div class="input-group">
                    <span class="input-group-text">
                      <i class="fas fa-mobile-alt"></i>
                    </span>
                    <input type="tel" 
                           class="form-control" 
                           id="de_phone_number_ol" 
                           required
                           placeholder="Enter phone number">
                  </div>
                  <div class="invalid-feedback">
                    Please enter a valid phone number
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <!-- Additional Notes -->
          <div class="mb-4">
            <label for="collectionNotes" class="form-label fw-medium">
              <i class="fas fa-sticky-note me-1"></i>
              Additional Notes (Optional):
            </label>
            <textarea class="form-control" 
                      id="collectionNotes_ol" 
                      rows="2" 
                      placeholder="Any additional information about the collection..."></textarea>
          </div>
          
          <!-- Submit Button -->
          <div class="d-grid">
            <button type="submit" class="btn btn-primary btn-lg py-3">
              <i class="fas fa-save me-2"></i>
              Save Collection Details
            </button>
          </div>
          
        </form>
      </div>
      <div class="modal-footer">
        <!-- <div class="w-100 d-flex justify-content-between"> -->
          <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times me-1"></i>
            Close
          </button>
        <!-- </div> -->
      </div>
    </div>
  </div>
</div>
</c:if>