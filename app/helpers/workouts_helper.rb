module WorkoutsHelper
  def workout_completion_button(sheet, workout, completion)
    spinner_icon = icon("hourglass-split")

    if completion&.series_zero?
      button_to sheet_workout_completion_path(sheet, workout), method: :delete, class: 'btn btn-outline-body fp-icon-btn',
        title: t('undo_completion'), aria: { label: t('undo_completion') }, data: { turbo_submits_with: spinner_icon } do
        icon("arrow-counterclockwise")
      end
    else
      button_to sheet_workout_completion_path(sheet, workout), class: 'btn btn-success fp-icon-btn',
        title: t('workouts.timer.complete_series'), aria: { label: t('workouts.timer.complete_series') }, data: { turbo_submits_with: spinner_icon } do
        icon("check-lg")
      end
    end
  end

  def workout_reset_button(sheet, workout, completion)
    return unless completion.present?
    return if completion&.series_zero?

    button_to sheet_workout_completion_path(sheet, workout), method: :delete,
      class: 'btn btn-sm btn-link text-body-secondary p-1 lh-1', title: t('workouts.timer.reset_series'), aria: { label: t('workouts.timer.reset_series') } do
      icon("arrow-counterclockwise")
    end
  end

  def format_interval(seconds)
    format("%02d:%02d", seconds / 60, seconds % 60) if seconds.present?
  end
end
