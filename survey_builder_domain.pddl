(define (domain survey_builder)
  (:requirements :strips :typing)
  (:types 
    prereg_doc
    block
    survey_document
    num
    question_element
    survey_title
    survey_introduction
    survey_conclusion
  )

  (:predicates
    (pre-registration-document ?doc - prereg_doc)
    (document-parsed ?doc - prereg_doc)
    (survey-form-created ?survey - survey_document)
    (block-created ?blk - block)
    (block-associated-with-survey ?blk - block ?doc - prereg_doc)
    (survey-title-extracted ?title - survey_title)
    (survey-introduction-extracted ?introduction - survey_introduction)
    (survey-conclusion-extracted ?conclusion - survey_conclusion)
    (blocks-counted ?doc - preregistration)
    (question-extracted ?question - question_element)
    (end-of-question)
    (not-end-of-question)
    (introduction-inserted)
    (question-inserted)
    (conclusion-inserted)
    (survey-title-inserted)
    (survey-form-implemented)
  )

  ;; Action to create a survey form
  (:action Create_a_text_survey_form
    :parameters (?doc - prereg_doc ?survey - survey_document)
    :precondition (and (pre-registration-document ?doc))
    :effect (and
      (survey-form-created ?survey))
  )

  ;; Action to create a block
  (:action Create_a_block
    :parameters (?b - block ?survey - survey_document)
    :precondition (and (survey-form-created ?survey))
    :effect (and
      (block-created ?b))
  )

  ;; Action to extract survey title
  (:action Extract_survey_title
    :parameters (?survey - survey_document ?title - survey_title)
    :precondition (and (survey-form-created ?survey))
    :effect (and
      (survey-title-extracted ?title))
  )

  ;; Action to extract survey introduction
  (:action Extract_survey_introduction
    :parameters (?survey - survey_document ?introduction - survey_introduction ?blk - block)
    :precondition (and (survey-form-created ?survey)
      (survey-title-inserted))
    :effect (and
      (survey-introduction-extracted ?introduction))
  )

  ;; Action to count required number of blocks
  (:action Count_required_number_of_blocks
    :parameters (?survey - survey_document ?num_blocks - num)
    :precondition (and
      (survey-form-created ?survey))
    :effect (and
      (blocks-counted ?num_blocks))
  )

  ;; Action to extract a question
  (:action Extract_a_question
    :parameters (?survey - survey_document ?q - question_element)
    :precondition (and
      (not-end-of-question)
      (survey-form-created ?survey)
      (introduction-inserted))
    :effect (and
      (question-extracted ?q))
  )

  ;; Action to decide if end of questions is reached
  (:action Is_end_of_questions
    :parameters ()
    :precondition (and
      (introduction-inserted))
    :effect (or (not-end-of-question) (end-of-question))
  )

  ;; Action to know if there are more questions
  (:action Are_more_questions
    :parameters ()
    :precondition (and
      (introduction-inserted))
    :effect (and (not (end-of-question)) (not-end-of-question))
  )

  ;; Action to insert survey title
  (:action Insert_survey_title
    :parameters (?title - survey_title ?blk - block)
    :precondition (and
      (block-created ?blk)
      (survey-title-extracted ?title))
    :effect (and
      (survey-title-inserted)
      (not (block-created ?blk)))
  )

  ;; Action to insert survey introduction
  (:action Insert_survey_introduction
    :parameters (?introduction - survey_introduction ?blk - block)
    :precondition (and
      (survey-title-inserted)
      (survey-introduction-extracted ?introduction)
      (block-created ?blk))
    :effect (and
      (introduction-inserted)
      (not (block-created ?blk)))
  )

  ;; Action to insert a question
  (:action Insert_a_question
    :parameters (?q - question_element ?blk - block)
    :precondition (and
      (introduction-inserted)
      (block-created ?blk)
      (question-extracted ?q))
    :effect (and
      (not (question-extracted ?q))
      (question-inserted)
      (not (block-created ?blk)))
  )

  ;; Action to insert a conclusion
  (:action Insert_a_conclusion
    :parameters (?conclusion - survey_conclusion ?blk - block)
    :precondition (and
      (survey-conclusion-extracted ?conclusion)
      (block-created ?blk))
    :effect (and
      (conclusion-inserted)
      (not (block-created ?blk)))
  )

  ;; Action to extract a conclusion
  (:action Extract_a_conclusion
    :parameters (?survey - survey_document ?conclusion - survey_conclusion)
    :precondition (and
      (survey-form-created ?survey)
      (end-of-question))
    :effect (and
      (survey-conclusion-extracted ?conclusion))
  )

)