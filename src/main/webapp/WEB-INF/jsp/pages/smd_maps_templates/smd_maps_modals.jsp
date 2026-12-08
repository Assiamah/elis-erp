<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="org.codehaus.jettison.json.*"%>
<%@ page import="com.google.gson.Gson"%>
<%@ page import="com.google.gson.GsonBuilder"%>
<%@ page import="org.codehaus.jettison.json.JSONArray"%>
<%@ page import="org.codehaus.jettison.json.JSONException"%>
<%@ page import="org.codehaus.jettison.json.JSONObject"%>

<style>

/* =====================================================
   ELIS SMD MODALS - EMERALD GREEN THEME
   Bootstrap 5 Compatible
===================================================== */

#smdparcelinformationfirst,
#smdparcelinformation,
#addsmdtransaction {
    --smd-dark: #064b39;
    --smd-primary: #087f5b;
    --smd-bright: #0ba26f;
    --smd-pale: #e8f7ee;
    --smd-border: #cce8d9;
}

/* Modal Content */

#smdparcelinformationfirst .modal-content,
#smdparcelinformation .modal-content,
#addsmdtransaction .modal-content {
    border: 0;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 24px 65px rgba(6, 75, 57, 0.23);
}

/* Modal Header */

#smdparcelinformationfirst .modal-header,
#smdparcelinformation .modal-header,
#addsmdtransaction .modal-header {
    background: linear-gradient(
        115deg,
        #064b39,
        #087f5b 65%,
        #0ba26f
    );
    color: #ffffff;
    border: 0;
    padding: 19px 24px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

/* Modal Title */

#smdparcelinformationfirst .modal-title,
#smdparcelinformation .modal-title,
#addsmdtransaction .modal-title {
    color: #ffffff !important;
    font-size: 1.13rem;
    font-weight: 700;
    margin: 0;
}

/* Bootstrap 5 Close Button */

#smdparcelinformationfirst .modal-header .btn-close,
#smdparcelinformation .modal-header .btn-close,
#addsmdtransaction .modal-header .btn-close {
    opacity: 1;
    margin: 0 0 0 auto;
    padding: 10px;
    border-radius: 8px;
    cursor: pointer;
    flex-shrink: 0;
    transition: background-color 0.2s ease;
}

#smdparcelinformationfirst .modal-header .btn-close:hover,
#smdparcelinformation .modal-header .btn-close:hover,
#addsmdtransaction .modal-header .btn-close:hover {
    background-color: rgba(255, 255, 255, 0.20);
}

#smdparcelinformationfirst .modal-header .btn-close:focus,
#smdparcelinformation .modal-header .btn-close:focus,
#addsmdtransaction .modal-header .btn-close:focus {
    box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.25);
}

/* Modal Body */

#smdparcelinformationfirst .modal-body,
#smdparcelinformation .modal-body,
#addsmdtransaction .modal-body {
    padding: 24px;
    background: #fbfefc;
}

#smdparcelinformationfirst .modal-body > .container,
#smdparcelinformation .modal-body > .container,
#addsmdtransaction .modal-body > .container {
    width: 100%;
    max-width: 100%;
    padding: 0;
}

/* Form Labels */

#smdparcelinformationfirst label,
#smdparcelinformation label,
#addsmdtransaction label {
    display: block;
    font-size: 0.82rem;
    font-weight: 700;
    color: #175a43;
    margin-bottom: 7px;
}

/* Form Controls */

#smdparcelinformationfirst .form-control,
#smdparcelinformation .form-control,
#addsmdtransaction .form-control {
    min-height: 39px;
    border: 1px solid var(--smd-border);
    border-radius: 8px;
    background: #ffffff;
    color: #263b33;
    box-shadow: none;
    transition: border-color 0.2s, box-shadow 0.2s;
}

#smdparcelinformationfirst .form-control:focus,
#smdparcelinformation .form-control:focus,
#addsmdtransaction .form-control:focus {
    border-color: var(--smd-bright);
    box-shadow: 0 0 0 3px rgba(11, 162, 111, 0.13);
}

#smdparcelinformationfirst .form-control[readonly],
#smdparcelinformation .form-control[readonly],
#addsmdtransaction .form-control[readonly] {
    background: #f0f7f2;
    color: #50665b;
}

/* Modal Footer */

#smdparcelinformationfirst .modal-footer,
#smdparcelinformation .modal-footer,
#addsmdtransaction .modal-footer {
    background: #f0f8f3;
    border-top: 1px solid var(--smd-border);
    padding: 14px 24px;
}

/* Primary and Success Buttons */

#smdparcelinformationfirst .btn-primary,
#smdparcelinformation .btn-primary,
#addsmdtransaction .btn-primary,
#addsmdtransaction .btn-success {
    background: var(--smd-primary) !important;
    border-color: var(--smd-primary) !important;
    color: #ffffff !important;
}

#smdparcelinformationfirst .btn-primary:hover,
#smdparcelinformation .btn-primary:hover,
#addsmdtransaction .btn-primary:hover,
#addsmdtransaction .btn-success:hover {
    background: var(--smd-dark) !important;
    border-color: var(--smd-dark) !important;
}

/* Secondary Buttons */

#smdparcelinformationfirst .btn-secondary,
#smdparcelinformation .btn-secondary,
#addsmdtransaction .btn-secondary {
    background: #ffffff;
    border: 1px solid #c4d8cb;
    color: var(--smd-dark);
}

#smdparcelinformationfirst .btn-secondary:hover,
#smdparcelinformation .btn-secondary:hover,
#addsmdtransaction .btn-secondary:hover {
    background: var(--smd-pale);
    color: var(--smd-dark);
}

/* General Buttons */

#smdparcelinformationfirst .btn,
#smdparcelinformation .btn,
#addsmdtransaction .btn {
    border-radius: 8px;
    font-weight: 600;
    padding: 8px 15px;
}

/* Section Heading */

#smdparcelinformationfirst .smd-section-title,
#smdparcelinformation .smd-section-title,
#addsmdtransaction .smd-section-title {
    font-size: 0.88rem;
    font-weight: 700;
    color: var(--smd-dark);
    background: var(--smd-pale);
    border-left: 4px solid var(--smd-primary);
    border-radius: 6px;
    padding: 11px 14px;
    margin-bottom: 18px;
}

/* Information Cards */

#smdparcelinformation .smd-information-card,
#addsmdtransaction .smd-information-card {
    background: #ffffff;
    border: 1px solid var(--smd-border);
    border-radius: 12px;
    padding: 18px;
    height: 100%;
}

/* Tables */

#smdparcelinformation .table-responsive {
    border: 1px solid var(--smd-border);
    border-radius: 10px;
    overflow: auto;
    margin-bottom: 17px;
}

#smdparcelinformation table {
    margin-bottom: 0;
    background: #ffffff;
}

#smdparcelinformation table thead th {
    background: #e2f3e5;
    color: #07543b;
    border-color: #cce8d9;
    font-size: 0.78rem;
    white-space: nowrap;
    padding: 11px;
    vertical-align: middle;
}

#smdparcelinformation table tbody td {
    border-color: #e4eee7;
    padding: 10px;
    vertical-align: middle;
    font-size: 0.83rem;
}

#smdparcelinformation table tbody tr:hover {
    background: #f2fbf5;
}

#smdparcelinformation .link-post {
    color: var(--smd-primary);
    font-weight: 600;
    text-decoration: none;
}

#smdparcelinformation .link-post:hover {
    text-decoration: underline;
}

/* Responsive Design */

@media (max-width: 767px) {

    #smdparcelinformationfirst .modal-body,
    #smdparcelinformation .modal-body,
    #addsmdtransaction .modal-body {
        padding: 16px;
    }

    #smdparcelinformationfirst .modal-header,
    #smdparcelinformation .modal-header,
    #addsmdtransaction .modal-header {
        padding: 15px 18px;
    }

    #smdparcelinformation .smd-information-card,
    #addsmdtransaction .smd-information-card {
        padding: 12px;
    }

}

</style>


<!-- =====================================================
     MODAL 1: NEW SMD PARCEL
====================================================== -->

<div class="modal fade"
     id="smdparcelinformationfirst"
     tabindex="-1"
     aria-labelledby="smdFirstModalTitle"
     aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-scrollable">

        <div class="modal-content">

            <!-- Modal Header -->

            <div class="modal-header">

                <h4 class="modal-title"
                    id="smdFirstModalTitle">

                    <i class="fas fa-draw-polygon me-2"></i>
                    SMD Parcel

                </h4>

                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal"
                        aria-label="Close">
                </button>

            </div>


            <!-- Modal Body -->

            <div class="modal-body">

                <input id="smd_gid_f"
                       name="smd_gid_f"
                       type="hidden"
                       value="0">

                <div class="container">

                    <div class="smd-section-title">

                        <i class="fas fa-map-marker-alt me-2"></i>
                        Parcel Information

                    </div>

                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_ref_no_f">
                                Reference Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_ref_no_f"
                                   readonly>

                        </div>

                        <div class="col-md-6">

                            <label for="smd_locality_f">
                                Locality
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_locality_f">

                        </div>

                    </div>


                    <div class="mb-3">

                        <label for="smd_wkt_polygon_f">
                            WKT Polygon
                        </label>

                        <input class="form-control"
                               type="text"
                               id="smd_wkt_polygon_f">

                    </div>


                    <div class="row g-3 align-items-end">

                        <div class="col-md-6">

                            <label for="smd_land_size_f">
                                Land Size
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_land_size_f">

                        </div>

                        <div class="col-md-6">

                            <button type="button"
                                    class="btn btn-primary w-100"
                                    id="btn_save_smd_parcel_details_f">

                                <i class="fas fa-save me-2"></i>
                                Save Parcel

                            </button>

                        </div>

                    </div>

                </div>

            </div>


            <!-- Modal Footer -->

            <div class="modal-footer">

                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">

                    <i class="fas fa-times me-1"></i>
                    Close

                </button>

            </div>

        </div>

    </div>

</div>


<!-- =====================================================
     MODAL 2: SMD PARCEL INFORMATION
====================================================== -->

<div class="modal fade"
     id="smdparcelinformation"
     tabindex="-1"
     aria-labelledby="smdParcelModalTitle"
     aria-hidden="true">

    <div class="modal-dialog modal-xl modal-dialog-scrollable">

        <div class="modal-content">

            <!-- Modal Header -->

            <div class="modal-header">

                <h4 class="modal-title"
                    id="smdParcelModalTitle">

                    <i class="fas fa-map-marked-alt me-2"></i>
                    SMD Parcel and Transaction Information

                </h4>

                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal"
                        aria-label="Close">
                </button>

            </div>


            <!-- Modal Body -->

            <div class="modal-body">

                <input id="smd_gid_p"
                       name="smd_gid_p"
                       type="hidden"
                       value="0">

                <div class="container">

                    <div class="row g-3">

                        <!-- LEFT SECTION: PARCEL DETAILS -->

                        <div class="col-lg-5">

                            <div class="smd-information-card">

                                <div class="smd-section-title">

                                    <i class="fas fa-map-marker-alt me-2"></i>
                                    Parcel Details

                                </div>


                                <div class="row g-3 mb-3">

                                    <div class="col-md-6">

                                        <label for="smd_ref_no">
                                            Reference Number
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_ref_no"
                                               readonly>

                                    </div>

                                    <div class="col-md-6">

                                        <label for="smd_locality">
                                            Locality
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_locality">

                                    </div>

                                </div>


                                <div class="row g-3 mb-3">

                                    <div class="col-md-6">

                                        <label for="smd_plotted_by">
                                            Plotted By
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_plotted_by"
                                               readonly>

                                    </div>

                                    <div class="col-md-6">

                                        <label for="smd_date_plott">
                                            Date Plotted
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_date_plott"
                                               readonly>

                                    </div>

                                </div>


                                <div class="mb-3">

                                    <label for="smd_mul_claim">
                                        Multiple Claim
                                    </label>

                                    <input class="form-control"
                                           type="text"
                                           id="smd_mul_claim"
                                           readonly>

                                </div>


                                <div class="smd-section-title">

                                    <i class="fas fa-history me-2"></i>
                                    Audit Information

                                </div>


                                <div class="row g-3 mb-3">

                                    <div class="col-md-6">

                                        <label for="smd_modified_by">
                                            Last Update By
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_modified_by"
                                               readonly>

                                    </div>

                                    <div class="col-md-6">

                                        <label for="smd_modified_date">
                                            Date Last Updated
                                        </label>

                                        <input class="form-control"
                                               type="text"
                                               id="smd_modified_date"
                                               readonly>

                                    </div>

                                </div>


                                <button type="button"
                                        class="btn btn-primary w-100"
                                        id="btn_save_smd_parcel_details">

                                    <i class="fas fa-save me-2"></i>
                                    Save Parcel Details

                                </button>

                            </div>

                        </div>


                        <!-- RIGHT SECTION: TRANSACTIONS -->

                        <div class="col-lg-7">

                            <div class="smd-information-card">

                                <div class="smd-section-title">

                                    <i class="fas fa-file-contract me-2"></i>
                                    Parcel Transactions

                                </div>


                                <div class="d-flex justify-content-end mb-3">

                                    <button type="button"
                                            class="btn btn-primary btn-sm"
                                            data-bs-toggle="modal"
                                            data-bs-target="#addsmdtransaction">

                                        <i class="fas fa-plus-circle me-1"></i>
                                        Add New Transaction

                                    </button>

                                </div>


                                <div class="table-responsive">

                                    <table class="table table-bordered table-hover"
                                           id="smd_transaction_dataTable"
                                           width="100%"
                                           cellspacing="0">

                                        <thead>

                                            <tr>

                                                <th>Name</th>

                                                <th>Grantor</th>

                                                <th>Multiple Claim</th>

                                                <th>Remarks</th>

                                                <th>Details</th>

                                            </tr>

                                        </thead>

                                        <tbody>
                                        </tbody>

                                    </table>

                                </div>


                                <!-- Scanned Documents -->

                                <div class="smd-section-title">

                                    <i class="fas fa-folder-open me-2"></i>
                                    Scanned Documents

                                </div>


                                <div class="table-responsive mb-0">

                                    <table class="table table-bordered table-hover"
                                           id="smd_scanned_documents_dataTable"
                                           width="100%"
                                           cellspacing="0">

                                        <thead>

                                            <tr>

                                                <th>Document Name</th>

                                                <th>Document Type</th>

                                            </tr>

                                        </thead>

                                        <tbody>
                                        </tbody>

                                    </table>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>


            <!-- Modal Footer -->

            <div class="modal-footer">

                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">

                    <i class="fas fa-times me-1"></i>
                    Close

                </button>

            </div>

        </div>

    </div>

</div>


<!-- =====================================================
     MODAL 3: ADD OR UPDATE SMD TRANSACTION
====================================================== -->

<div class="modal fade"
     id="addsmdtransaction"
     tabindex="-1"
     aria-labelledby="smdAddTransactionTitle"
     aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-scrollable">

        <div class="modal-content">

            <!-- Modal Header -->

            <div class="modal-header">

                <h4 class="modal-title"
                    id="smdAddTransactionTitle">

                    <i class="fas fa-file-signature me-2"></i>
                    SMD Transaction Information

                </h4>

                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal"
                        aria-label="Close">
                </button>

            </div>


            <!-- Modal Body -->

            <div class="modal-body">

                <input id="smd_tr_gid"
                       name="smd_tr_gid"
                       type="hidden"
                       value="">

                <input id="smd_tr_t_id"
                       name="smd_tr_t_id"
                       type="hidden"
                       value="0">

                <div class="container">


                    <!-- Reference Information -->

                    <div class="smd-section-title">

                        <i class="fas fa-hashtag me-2"></i>
                        Reference Information

                    </div>


                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_tr_reference_number">
                                Reference Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_reference_number"
                                   readonly>

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_cc_number">
                                CC Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_cc_number">

                        </div>

                    </div>


                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_tr_regional_number">
                                Regional Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_regional_number">

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_job_number">
                                Job Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_job_number">

                        </div>

                    </div>


                    <!-- Party Information -->

                    <div class="smd-section-title">

                        <i class="fas fa-users me-2"></i>
                        Party Information

                    </div>


                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_tr_applicant_name">
                                Applicant Name
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_applicant_name">

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_grantor_name">
                                Grantor Name
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_grantor_name">

                        </div>

                    </div>


                    <!-- Transaction Details -->

                    <div class="smd-section-title">

                        <i class="fas fa-file-alt me-2"></i>
                        Transaction Details

                    </div>


                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_tr_purpose">
                                Purpose
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_purpose">

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_plan_number">
                                Plan Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_plan_number">

                        </div>

                    </div>


                    <div class="row g-3 mb-3">

                        <div class="col-md-6">

                            <label for="smd_tr_old_ref_number">
                                Old Reference Number
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_old_ref_number">

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_mul_claim">
                                Multiple Claim Status
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_mul_claim">

                        </div>

                    </div>


                    <div class="mb-3">

                        <label for="smd_tr_remarks">
                            Remarks
                        </label>

                        <textarea class="form-control"
                                  id="smd_tr_remarks"
                                  rows="3"></textarea>

                    </div>


                    <!-- Audit Information -->

                    <div class="smd-section-title">

                        <i class="fas fa-history me-2"></i>
                        Audit Information

                    </div>


                    <div class="row g-3">

                        <div class="col-md-6">

                            <label for="smd_tr_modified_by">
                                Last Update By
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_modified_by"
                                   readonly>

                        </div>

                        <div class="col-md-6">

                            <label for="smd_tr_modified_date">
                                Date Last Updated
                            </label>

                            <input class="form-control"
                                   type="text"
                                   id="smd_tr_modified_date"
                                   readonly>

                        </div>

                    </div>

                </div>

            </div>


            <!-- Modal Footer -->

            <div class="modal-footer">

                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">

                    <i class="fas fa-times me-1"></i>
                    Close

                </button>


                <button type="button"
                        class="btn btn-success"
                        id="btn_save_smd_transaction">

                    <i class="fas fa-save me-1"></i>
                    Save Transaction

                </button>

            </div>

        </div>

    </div>

</div>