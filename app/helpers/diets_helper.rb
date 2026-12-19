module DietsHelper
  def diet_completion_button(sheet, diet, completed)
    spinner_icon = icon("hourglass-split")

    if completed.present?
      button_to sheet_diet_completion_path(sheet, diet), method: :delete, class: 'btn btn-outline-body fp-icon-btn',
        title: t('undo_completion'), aria: { label: t('undo_completion') }, data: { turbo_submits_with: spinner_icon } do
        icon("arrow-counterclockwise")
      end
    else
      button_to sheet_diet_completion_path(sheet, diet), class: 'btn btn-orange fp-icon-btn',
        title: t('complete'), aria: { label: t('complete') }, data: { turbo_submits_with: spinner_icon } do
        icon("check-lg")
      end
    end
  end
end
