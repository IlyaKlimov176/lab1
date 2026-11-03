ALTER TABLE public.study_groups
ADD CONSTRAINT fk_group_curator
FOREIGN KEY (group_curator_id)
REFERENCES public.teachers(teacher_id);