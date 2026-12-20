<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<style>
.rlc-meeting-page{--rlc-green:#087b58;--rlc-deep:#07543f;--rlc-soft:#edf7f1;--rlc-line:#dcebe2;--rlc-ink:#263a30}
.rlc-meeting-page .rlc-hero{background:linear-gradient(120deg,#07543f,#0b8b62);border-radius:16px;color:#fff;padding:25px 28px;box-shadow:0 12px 28px #07543f20}
.rlc-meeting-page .rlc-hero h1,.rlc-meeting-page .rlc-hero p,.rlc-meeting-page .rlc-hero .breadcrumb-item,.rlc-meeting-page .rlc-hero .breadcrumb-item a{color:#fff!important}
.rlc-meeting-page .rlc-hero .breadcrumb-item+.breadcrumb-item:before{color:#ffffff9c}
.rlc-meeting-page .card{border:1px solid var(--rlc-line);border-radius:14px;box-shadow:0 5px 18px #203a2c0b}
.rlc-meeting-page .queue-icon{width:46px;height:46px;border-radius:13px;background:var(--rlc-soft);color:var(--rlc-green);display:inline-flex;align-items:center;justify-content:center;font-size:1.2rem}
.rlc-meeting-page .nav-tabs{gap:8px}
.rlc-meeting-page .nav-tabs .nav-link{border:1px solid transparent;border-radius:10px 10px 0 0;color:#60736a;font-weight:600;padding:.8rem 1rem}
.rlc-meeting-page .nav-tabs .nav-link.active{color:var(--rlc-deep);background:#fff;border-color:var(--rlc-line) var(--rlc-line) #fff}
.rlc-meeting-page .nav-tabs .badge{font-size:.72rem}
.rlc-meeting-page .table thead th{white-space:nowrap;background:#f4f8f5;color:#5f7268;font-size:.75rem;text-transform:uppercase;letter-spacing:.035em;border-bottom-color:var(--rlc-line)}
.rlc-meeting-page .table tbody td{vertical-align:middle;border-color:#edf2ee}
.rlc-meeting-page .history-stat{border:1px solid var(--rlc-line);border-radius:13px;background:#fff;padding:18px;height:100%}
.rlc-meeting-page .history-stat .count{font-size:1.8rem;font-weight:700;color:var(--rlc-ink)}
.rlc-meeting-page .empty-state{border:1px dashed #d5e4db;border-radius:13px;background:#fbfdfb}
.rlc-meeting-page .decision-panel{border:1px solid #cfe4d7;background:#f7fbf8;border-radius:13px}
@media(max-width:767px){.rlc-meeting-page .rlc-hero{padding:20px}.rlc-meeting-page .nav-tabs{flex-wrap:nowrap;overflow-x:auto}.rlc-meeting-page .nav-tabs .nav-link{white-space:nowrap}}
</style>

<div class="main-content app-content rlc-meeting-page">
    <div class="container-fluid page-container py-3">
        <section class="rlc-hero mb-4">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                <div>
                    <div class="small text-white-50 text-uppercase fw-semibold mb-1">Regional Lands Commission</div>
                    <h1 class="page-title fw-semibold fs-4 mb-1">RLC Meeting Management</h1>
                    <p class="mb-0 text-white-50">Review applications ready for consideration and monitor meeting decisions.</p>
                </div>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="javascript:void(0);">ELIS</a></li>
                    <li class="breadcrumb-item active" aria-current="page">RLC Meeting Management</li>
                </ol>
            </div>
        </section>

        <div class="card">
            <div class="card-header bg-white border-bottom-0 p-3 p-lg-4">
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                    <div class="d-flex align-items-center gap-3">
                        <span class="queue-icon"><i class="ri-calendar-check-line"></i></span>
                        <div>
                            <h5 class="mb-1 fw-semibold">Meeting Application Queue</h5>
                            <p class="text-muted small mb-0">Applications are grouped by their current RLC meeting status.</p>
                        </div>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm" onclick="window.location.reload()">
                        <i class="ri-refresh-line me-1"></i>Refresh
                    </button>
                </div>
            </div>

            <div class="card-body pt-0 p-3 p-lg-4">
                <ul class="nav nav-tabs" id="rlcMeetingTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="rlc-ready-tab" data-bs-toggle="tab" data-bs-target="#rlc-ready-pane" type="button" role="tab" aria-controls="rlc-ready-pane" aria-selected="true">
                            <i class="ri-inbox-archive-line me-1"></i>Ready for RLC Meeting
                            <span class="badge rounded-pill bg-success ms-2">${empty ready_for_rlc_meeting ? 0 : ready_for_rlc_meeting}</span>
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <c:set var="approvedRlcCount" value="${empty count_for_approved_rlc_meeting_application ? 0 : count_for_approved_rlc_meeting_application}" />
                        <c:set var="rejectedRlcCount" value="${empty count_for_rejected_rlc_meeting_application ? 0 : count_for_rejected_rlc_meeting_application}" />
                        <c:set var="rlcHistoryCount" value="${approvedRlcCount + rejectedRlcCount}" />
                        <button class="nav-link" id="rlc-history-tab" data-bs-toggle="tab" data-bs-target="#rlc-history-pane" type="button" role="tab" aria-controls="rlc-history-pane" aria-selected="false">
                            <i class="ri-history-line me-1"></i>History
                            <span class="badge rounded-pill bg-secondary ms-2">${rlcHistoryCount}</span>
                        </button>
                    </li>
                </ul>

                <div class="tab-content pt-4" id="rlcMeetingTabContent">
                    <div class="tab-pane fade show active" id="rlc-ready-pane" role="tabpanel" aria-labelledby="rlc-ready-tab" tabindex="0">
                        <div class="d-flex justify-content-between align-items-end flex-wrap gap-2 mb-3">
                            <div>
                                <h5 class="mb-1">Ready for RLC Meeting</h5>
                                <p class="text-muted small mb-0">Applications awaiting RLC meeting consideration in your region.</p>
                            </div>
                            <span class="text-muted small"><i class="ri-information-line me-1"></i>${empty ready_for_rlc_meeting ? 0 : ready_for_rlc_meeting} application(s)</span>
                        </div>
                        <div class="decision-panel p-3 mb-3 d-none" id="rlcDecisionPanel">
                            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                                <div><span class="fw-semibold">Selected applications</span><span class="small text-muted ms-2"><span id="rlcSelectedCount">0</span> job(s)</span></div>
                                <div class="d-flex align-items-center gap-2">
                                    <button type="button" class="btn btn-outline-secondary btn-sm" id="clearRlcSelection">Clear selection</button>
                                    <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#rlcDecisionModal"><i class="ri-edit-box-line me-1"></i>Add Decision</button>
                                </div>
                            </div>
                        </div>
                        <c:if test="${not empty ready_for_rlc_meeting_list}">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0" id="readyForRlcMeetingTable" style="width:100%">
                                <thead><tr>
                                    <th><input class="form-check-input select-all-ready-rlc" type="checkbox" aria-label="Select all visible applications"></th><th>#</th><th>Job Number</th><th>Applicant</th><th>Case Number</th>
                                    <th>Application Type</th><th>Instrument</th><th>Parcel / Plot</th>
                                    <th>GLPIN</th><th>Locality</th><!--<th>Plan Reference</th>--><th>Extent</th><th>Meeting Status</th><!--<th>Grantor(s)</th>-->
                                </tr></thead>
                                <tbody>
                                    <c:forEach items="${ready_for_rlc_meeting_list}" var="app" varStatus="row">
                                        <tr>
                                            <td><input class="form-check-input rlc-row-select" type="checkbox" value="${fn:escapeXml(app.job_number)}" aria-label="Select job ${fn:escapeXml(app.job_number)}"></td>
                                            <td>${row.count}</td>
                                            <td><span class="fw-semibold text-primary">${fn:escapeXml(app.job_number)}</span></td>
                                            <td>${empty app.ar_name ? '--' : fn:escapeXml(app.ar_name)}</td>
                                            <td><span class="badge bg-light text-dark">${empty app.case_number ? '--' : fn:escapeXml(app.case_number)}</span></td>
                                            <td>${empty app.business_process_sub_name ? '--' : fn:escapeXml(app.business_process_sub_name)}</td>
                                            <td>${empty app.nature_of_instrument ? '--' : fn:escapeXml(app.nature_of_instrument)}</td>
                                            <td>${empty app.parcel_description ? (empty app.plot_number ? '--' : fn:escapeXml(app.plot_number)) : fn:escapeXml(app.parcel_description)}</td>
                                            <td>${empty app.glpin ? '--' : fn:escapeXml(app.glpin)}</td>
                                            <td>${empty app.locality ? '--' : fn:escapeXml(app.locality)}</td>
                                            <!-- <td>${empty app.registry_mapref ? (empty app.plan_no ? (empty app.ltr_plan_no ? '--' : fn:escapeXml(app.ltr_plan_no)) : fn:escapeXml(app.plan_no)) : fn:escapeXml(app.registry_mapref)}</td> -->
                                            <td>${empty app.extent ? '--' : fn:escapeXml(app.extent)}</td>
                                            <td><span class="badge bg-warning-subtle text-warning-emphasis">Ready For Meeting</span></td>
                                            <!-- <td>${empty app.grantors_name ? '--' : fn:escapeXml(app.grantors_name)}</td> -->
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        </c:if>
                        <c:if test="${empty ready_for_rlc_meeting_list}">
                            <div class="empty-state text-center p-5 mt-3">
                                <span class="queue-icon mb-3"><i class="ri-inbox-line"></i></span>
                                <h6 class="fw-semibold">No applications are ready for an RLC meeting</h6>
                                <p class="text-muted small mb-0">Applications added to the meeting list will appear here.</p>
                            </div>
                        </c:if>
                    </div>

                    <div class="tab-pane fade" id="rlc-history-pane" role="tabpanel" aria-labelledby="rlc-history-tab" tabindex="0">
                        <div class="d-flex justify-content-between align-items-end flex-wrap gap-3 mb-4">
                            <div>
                                <h5 class="mb-1">RLC Meeting History</h5>
                                <p class="text-muted small mb-0">Filter approved and rejected applications by decision date and status.</p>
                            </div>
                            <span class="text-muted small"><i class="ri-filter-3-line me-1"></i><span id="rlcHistoryVisibleCount">0</span> record(s) loaded</span>
                        </div>
                        <div class="row g-3 mb-4">
                            <div class="col-md-4">
                                <div class="history-stat d-flex align-items-center gap-3">
                                    <span class="queue-icon"><i class="ri-check-double-line"></i></span>
                                    <div><div class="small text-muted">Approved</div><div class="count">${approvedRlcCount}</div></div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="history-stat d-flex align-items-center gap-3">
                                    <span class="queue-icon" style="background:#fff1f0;color:#bd514a"><i class="ri-close-circle-line"></i></span>
                                    <div><div class="small text-muted">Rejected</div><div class="count">${rejectedRlcCount}</div></div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="history-stat d-flex align-items-center gap-3">
                                    <span class="queue-icon"><i class="ri-stack-line"></i></span>
                                    <div><div class="small text-muted">Total Decisions</div><div class="count">${rlcHistoryCount}</div></div>
                                </div>
                            </div>
                        </div>

                        <div class="card border-0 bg-light mb-3">
                            <div class="card-body">
                                <div class="row g-3 align-items-end">
                                    <div class="col-md-4 col-lg-3">
                                        <label class="form-label fw-semibold" for="rlcHistoryStartDate">Decision date from</label>
                                        <input class="form-control" type="date" id="rlcHistoryStartDate">
                                    </div>
                                    <div class="col-md-4 col-lg-3">
                                        <label class="form-label fw-semibold" for="rlcHistoryEndDate">Decision date to</label>
                                        <input class="form-control" type="date" id="rlcHistoryEndDate">
                                    </div>
                                    <div class="col-md-4 col-lg-3">
                                        <label class="form-label fw-semibold" for="rlcHistoryStatus">Decision status</label>
                                        <select class="form-select" id="rlcHistoryStatus">
                                            <option value="all">All statuses</option>
                                            <option value="approved">Approved</option>
                                            <option value="rejected">Rejected</option>
                                        </select>
                                    </div>
                                    <div class="col-lg-3 d-flex gap-2">
                                        <button type="button" class="btn btn-success flex-grow-1" id="filterRlcHistory"><i class="ri-filter-line me-1"></i>Load History</button>
                                        <button type="button" class="btn btn-outline-secondary" id="clearRlcHistoryFilters" title="Clear filters"><i class="ri-refresh-line"></i></button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="empty-state text-center p-4" id="rlcHistoryInitialPrompt">
                            <i class="ri-calendar-event-line fs-3 text-success"></i>
                            <p class="fw-semibold mt-2 mb-1">Select a decision date range</p>
                            <p class="text-muted small mb-0">Choose both dates, then select Load History to view decisions.</p>
                        </div>
                        <div id="rlcHistoryResults" class="d-none">
                        <c:if test="${not empty rlc_meeting_history_list}">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0" id="rlcMeetingHistoryTable" style="width:100%">
                                <thead><tr>
                                    <th>#</th><th>Decision Date</th><th>Decision Status</th><th>Job Number</th>
                                    <th>Applicant</th><th>Case Number</th><th>Application Type</th><th>Decision Note</th><th>Decided By</th>
                                </tr></thead>
                                <tbody>
                                    <c:forEach items="${rlc_meeting_history_list}" var="history" varStatus="row">
                                        <tr class="${history.decision_status == 'Approved' ? 'table-success' : history.decision_status == 'Rejected' ? 'table-danger' : ''}"
                                            data-decision-date="${fn:escapeXml(history.decision_date_key)}"
                                            data-decision-status="${fn:escapeXml(fn:toLowerCase(history.decision_status))}">
                                            <td>${row.count}</td>
                                            <td>${empty history.decision_date ? '--' : fn:escapeXml(history.decision_date)}</td>
                                            <td><span class="badge ${history.decision_status == 'Approved' ? 'bg-success' : 'bg-danger'}">${fn:escapeXml(history.decision_status)}</span></td>
                                            <td class="fw-semibold">${fn:escapeXml(history.job_number)}</td>
                                            <td>${empty history.ar_name ? '--' : fn:escapeXml(history.ar_name)}</td>
                                            <td>${empty history.case_number ? '--' : fn:escapeXml(history.case_number)}</td>
                                            <td>${empty history.business_process_sub_name ? '--' : fn:escapeXml(history.business_process_sub_name)}</td>
                                            <td class="text-wrap" style="min-width:220px">${empty history.decision_note ? '--' : fn:escapeXml(history.decision_note)}</td>
                                            <td>${empty history.decision_made_by ? '--' : fn:escapeXml(history.decision_made_by)}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                            <div id="rlcHistoryNoMatches" class="empty-state text-center p-4 mt-3 d-none">
                                <i class="ri-search-eye-line fs-3 text-muted"></i>
                                <p class="mb-0 mt-2 fw-semibold">No decision records match these filters.</p>
                            </div>
                        </div>
                        </c:if>
                        <div class="empty-state text-center p-4 d-none" id="rlcHistoryNoData">
                            <span class="queue-icon mb-3"><i class="ri-history-line"></i></span>
                            <h6 class="fw-semibold">No decision records found</h6>
                            <p class="text-muted small mb-0">No RLC decisions match the selected date range and status.</p>
                        </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="rlcDecisionModal" tabindex="-1" aria-labelledby="rlcDecisionModalLabel" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered modal-lg modal-dialog-scrollable">
        <div class="modal-content border-0 shadow-lg">
            <div class="modal-header bg-success text-white">
                <div>
                    <h5 class="modal-title text-white mb-1" id="rlcDecisionModalLabel"><i class="ri-edit-box-line me-2"></i>Record RLC Meeting Decision</h5>
                    <p class="small text-white-50 mb-0">Add a decision note, then approve or reject the selected jobs.</p>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <div class="bg-light border rounded-3 p-3 mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="fw-semibold">Selected jobs</span>
                        <span class="badge bg-success"><span id="rlcModalSelectedCount">0</span> selected</span>
                    </div>
                    <div class="small text-muted text-break" id="rlcDecisionSelectionPreview">No jobs selected</div>
                </div>
                <label class="form-label fw-semibold" for="rlcDecisionNote">Decision note <span class="text-danger">*</span></label>
                <textarea class="form-control" id="rlcDecisionNote" rows="4" maxlength="2000" placeholder="Enter the RLC meeting decision note" required></textarea>
                <div class="form-text">The note will be recorded for each selected job.</div>
            </div>
            <div class="modal-footer bg-light justify-content-between">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <div class="d-flex gap-2">
                    <button type="button" class="btn btn-danger rlc-decision-submit" data-decision="Rejected"><i class="ri-close-circle-line me-1"></i>Reject</button>
                    <button type="button" class="btn btn-success rlc-decision-submit" data-decision="Approved"><i class="ri-check-double-line me-1"></i>Approve</button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    if (!window.jQuery) return;
    var $table = jQuery('#readyForRlcMeetingTable');
    var dataTable = null;
    if (window.jQuery && jQuery.fn.DataTable && document.getElementById('readyForRlcMeetingTable')) {
        dataTable = $table.DataTable({
            pageLength: 25,
            lengthMenu: [[10, 25, 50, 100], [10, 25, 50, 100]],
            order: [[2, 'asc']],
            scrollX: true,
            language: { emptyTable: 'No applications are ready for an RLC meeting.' }
        });
    }

    var rlcHistoryLoaded = false;

    function filterRlcHistoryRows() {
        if (!rlcHistoryLoaded) return;

        var historyRows = document.querySelectorAll('#rlcMeetingHistoryTable tbody tr');
        jQuery('#rlcHistoryInitialPrompt').addClass('d-none');
        jQuery('#rlcHistoryResults').removeClass('d-none');
        if (!historyRows.length) {
            jQuery('#rlcHistoryVisibleCount').text(0);
            jQuery('#rlcHistoryNoMatches').addClass('d-none');
            jQuery('#rlcMeetingHistoryTable').addClass('d-none');
            jQuery('#rlcHistoryNoData').removeClass('d-none');
            return;
        }

        var startDate = document.getElementById('rlcHistoryStartDate').value;
        var endDate = document.getElementById('rlcHistoryEndDate').value;
        var selectedStatus = document.getElementById('rlcHistoryStatus').value;
        var visibleCount = 0;

        historyRows.forEach(function(row) {
            var rowDate = row.dataset.decisionDate || '';
            var rowStatus = row.dataset.decisionStatus || '';
            var dateMatches = (!startDate || (rowDate && rowDate >= startDate))
                && (!endDate || (rowDate && rowDate <= endDate));
            var statusMatches = selectedStatus === 'all' || rowStatus === selectedStatus;
            var visible = dateMatches && statusMatches;

            row.classList.toggle('d-none', !visible);
            if (visible) visibleCount++;
        });

        jQuery('#rlcHistoryVisibleCount').text(visibleCount);
        jQuery('#rlcHistoryNoMatches').toggleClass('d-none', visibleCount > 0 || !rlcHistoryLoaded);
        jQuery('#rlcMeetingHistoryTable').toggleClass('d-none', visibleCount === 0);
        jQuery('#rlcHistoryNoData').addClass('d-none');
    }

    jQuery(document).on('click', '#filterRlcHistory', function() {
        var startDate = document.getElementById('rlcHistoryStartDate').value;
        var endDate = document.getElementById('rlcHistoryEndDate').value;
        if (!startDate || !endDate) {
            Swal.fire('Date range required', 'Select both a start date and an end date before loading history.', 'warning');
            return;
        }
        if (startDate > endDate) {
            Swal.fire('Invalid date range', 'The start date must be on or before the end date.', 'warning');
            return;
        }
        rlcHistoryLoaded = true;
        filterRlcHistoryRows();
    });
    jQuery(document).on('change', '#rlcHistoryStatus', function() {
        if (rlcHistoryLoaded) filterRlcHistoryRows();
    });
    jQuery(document).on('click', '#clearRlcHistoryFilters', function() {
        jQuery('#rlcHistoryStartDate, #rlcHistoryEndDate').val('');
        jQuery('#rlcHistoryStatus').val('all');
        rlcHistoryLoaded = false;
        jQuery('#rlcHistoryVisibleCount').text(0);
        jQuery('#rlcHistoryResults').addClass('d-none');
        jQuery('#rlcHistoryNoData, #rlcHistoryNoMatches').addClass('d-none');
        jQuery('#rlcHistoryInitialPrompt').removeClass('d-none');
    });

    function getSelectedRlcJobs() {
        var $selected = dataTable ? dataTable.$('.rlc-row-select:checked') : jQuery('.rlc-row-select:checked');
        return $selected.map(function() { return String(this.value || '').trim(); }).get().filter(Boolean);
    }

    function refreshRlcSelection() {
        var selectedJobs = getSelectedRlcJobs();
        var selectedCount = selectedJobs.length;
        var $currentPageRows = dataTable ? dataTable.rows({ page: 'current' }).nodes().to$() : jQuery('#readyForRlcMeetingTable tbody tr');
        var pageCheckboxes = $currentPageRows.find('.rlc-row-select');
        var pageCheckedCount = pageCheckboxes.filter(':checked').length;
        jQuery('.select-all-ready-rlc')
            .prop('checked', pageCheckboxes.length > 0 && pageCheckedCount === pageCheckboxes.length)
            .prop('indeterminate', pageCheckedCount > 0 && pageCheckedCount < pageCheckboxes.length);
        jQuery('#rlcSelectedCount').text(selectedCount);
        jQuery('#rlcModalSelectedCount').text(selectedCount);
        jQuery('#rlcDecisionSelectionPreview').text(selectedCount ? selectedJobs.join(', ') : 'No jobs selected');
        jQuery('#rlcDecisionPanel').toggleClass('d-none', selectedCount === 0);
    }

    jQuery(document).on('change', '.rlc-row-select', refreshRlcSelection);
    jQuery(document).on('change', '.select-all-ready-rlc', function() {
        var checked = this.checked;
        var $visibleRows = dataTable ? dataTable.rows({ page: 'current' }).nodes().to$() : jQuery('#readyForRlcMeetingTable tbody tr');
        $visibleRows.find('.rlc-row-select').prop('checked', checked);
        refreshRlcSelection();
    });
    if (dataTable) {
        dataTable.on('draw', function() {
            refreshRlcSelection();
        });
    }
    jQuery(document).on('click', '#clearRlcSelection', function() {
        if (dataTable) dataTable.$('.rlc-row-select').prop('checked', false);
        else jQuery('.rlc-row-select').prop('checked', false);
        jQuery('.select-all-ready-rlc').prop('checked', false);
        refreshRlcSelection();
    });

    jQuery(document).on('click', '.rlc-decision-submit', function() {
        var $button = jQuery(this);
        var decision = $button.data('decision');
        var jobNumbers = getSelectedRlcJobs();
        var decisionNote = jQuery('#rlcDecisionNote').val().trim();

        if (!jobNumbers.length) {
            Swal.fire('Select applications', 'Select at least one job to record a meeting decision.', 'warning');
            return;
        }
        if (!decisionNote) {
            Swal.fire('Decision note required', 'Enter a note for this RLC meeting decision.', 'warning');
            jQuery('#rlcDecisionNote').trigger('focus');
            return;
        }

        Swal.fire({
            title: decision + ' selected applications?',
            text: 'This will record the ' + decision.toLowerCase() + ' decision for ' + jobNumbers.length + ' job(s).',
            icon: 'question',
            showCancelButton: true,
            confirmButtonText: 'Confirm ' + decision,
            cancelButtonText: 'Cancel',
            confirmButtonColor: decision === 'Approved' ? '#198754' : '#dc3545'
        }).then(function(result) {
            if (!result.isConfirmed) return;

            jQuery.ajax({
                type: 'POST',
                url: 'Case_Management_Serv',
                data: {
                    request_type: 'update_rlc_meeting_decision',
                    job_numbers: JSON.stringify(jobNumbers),
                    decision_status: decision,
                    decision_note: decisionNote
                },
                beforeSend: function() { $button.prop('disabled', true); },
                success: function(response) {
                    if (parseInt(response, 10) === 1) {
                        var decisionModal = bootstrap.Modal.getInstance(document.getElementById('rlcDecisionModal'));
                        if (decisionModal) decisionModal.hide();
                        Swal.fire('Decision recorded', 'The selected jobs have been marked ' + decision.toLowerCase() + '.', 'success')
                            .then(function() { window.location.reload(); });
                        return;
                    }
                    Swal.fire('Unable to record decision', typeof response === 'string' && response.trim() ? response : 'The RLC decision could not be saved.', 'error');
                    $button.prop('disabled', false);
                },
                error: function() {
                    Swal.fire('Request failed', 'Could not save the RLC decision. Please try again.', 'error');
                    $button.prop('disabled', false);
                }
            });
        });
    });
});
</script>
