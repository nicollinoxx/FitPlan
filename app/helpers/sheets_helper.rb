module SheetsHelper
  SHEET_ORIGIN_ICONS = { copied: "files", suggested: "stars", manual: "pencil" }.freeze

  def sheet_origin(sheet)
    icon_label SHEET_ORIGIN_ICONS[sheet.origin], t("sheets.show.origins.#{sheet.origin}"), class: "me-1"
  end

  def sheet_icon(sheet)
    sheet.workout? ? "heart-pulse" : "egg-fried"
  end

  def sheet_type_label(sheet)
    t(sheet.sheet_type)
  end

  def sheet_color(sheet)
    sheet.workout? ? "success" : "orange"
  end

  def sheet_diets_or_workouts_path(sheet)
    sheet.workout? ? sheet_workouts_path(sheet) : sheet_diets_path(sheet)
  end

  def sheet_completion_button(sheet)
    if sheet.completed?
      button_to sheet_completion_path(sheet), method: :delete, class: "btn btn-outline-body fp-icon-btn",
        title: t("undo_completion"), aria: { label: t("undo_completion") } do
        icon("arrow-counterclockwise")
      end
    else
      button_to sheet_completion_path(sheet), class: "btn btn-#{sheet_color(sheet)} fp-icon-btn",
        title: t("complete"), aria: { label: t("complete") } do
        icon("check-lg")
      end
    end
  end

  def sheet_filter_applied?
    params[:type].present? || params[:completed].present?
  end

  def sheet_filter_params(type: params[:type], completed: params[:completed], search: params[:search])
    { type: type, completed: completed, search: search }
  end
end
