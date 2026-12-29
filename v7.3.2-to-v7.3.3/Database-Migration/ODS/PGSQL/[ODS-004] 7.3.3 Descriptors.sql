-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds the values of the descriptors that are new in Data Standard 6.2. Values that already exist are skipped.

-- If a statement fails, nothing is changed.
BEGIN;

DO $$
BEGIN
    IF to_regprocedure('util.getedfistandardversion()') IS NULL THEN
        RAISE EXCEPTION 'This is not an Ed-Fi ODS database. Nothing was changed.';
    END IF;
    IF util.GetEdFiStandardVersion() IS DISTINCT FROM '6.2' THEN
        RAISE EXCEPTION 'Run [ODS-001] 7.3.3 Update.sql first. Nothing was changed.';
    END IF;
END
$$;

-- ChoiceStatusDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/ChoiceStatusDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.ChoiceStatusDescriptor'
FROM (VALUES
    ('Completed', 'Completed', 'The student has completed the choice.'),
    ('Declined', 'Declined', 'The student has declined the choice.'),
    ('Recommended', 'Recommended', 'The choice was recommended to the student but has not been selected.'),
    ('Selected', 'Selected', 'The student has selected the choice.'),
    ('Undecided', 'Undecided', 'The student has not yet decided on the choice.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/ChoiceStatusDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.ChoiceStatusDescriptor (ChoiceStatusDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/ChoiceStatusDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.ChoiceStatusDescriptor x WHERE x.ChoiceStatusDescriptorId = d.DescriptorId);

-- ContactResponsibilityDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/ContactResponsibilityDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.ContactResponsibilityDescriptor'
FROM (VALUES
    ('Attendance', 'Attendance', 'The contact is to be invited to and participate in the student''s attendance and related meetings.'),
    ('Bus-route responsibilities', 'Bus-route responsibilities', 'The contact is responsible for Bus route information transporting the student to and from school or program services.'),
    ('IDEA Parent', 'IDEA Parent', 'The contact who acts as the parent under IDEA and is responsible for participating in decisions about the student''s IEP, including consenting to evaluations, services, and placement.'),
    ('Mailing', 'Mailing', 'The contact responsible for the purposes of sending and receiving correspondence, documents, or other items requiring a mailing address.'),
    ('Nurse-Related Contact', 'Nurse-Related Contact', 'The contact is to be notified in the event of a medical emergency involving the student.'),
    ('Texting', 'Texting', 'The contact responsible for the purposes of sending and receiving text messages related to the student.'),
    ('Transportation', 'Transportation', 'The contact is authorized to pick up the student from school or program activities.'),
    ('Other program-specific responsibilities', 'Other program-specific responsibilities', 'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/ContactResponsibilityDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.ContactResponsibilityDescriptor (ContactResponsibilityDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/ContactResponsibilityDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.ContactResponsibilityDescriptor x WHERE x.ContactResponsibilityDescriptorId = d.DescriptorId);

-- MeetingTypeDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/MeetingTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.MeetingTypeDescriptor'
FROM (VALUES
    ('Initial Planning Meeting', 'Initial Planning Meeting', 'A meeting held to develop the student''s graduation plan for the first time.'),
    ('Plan Amendment Meeting', 'Plan Amendment Meeting', 'A meeting held to change an existing graduation plan.'),
    ('Plan Finalization Meeting', 'Plan Finalization Meeting', 'A meeting held to finalize the student''s graduation plan.'),
    ('Plan Review Meeting', 'Plan Review Meeting', 'A meeting held to review the student''s graduation plan and progress toward it.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/MeetingTypeDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.MeetingTypeDescriptor (MeetingTypeDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/MeetingTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.MeetingTypeDescriptor x WHERE x.MeetingTypeDescriptorId = d.DescriptorId);

-- ParticipantTypeDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/ParticipantTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.ParticipantTypeDescriptor'
FROM (VALUES
    ('Administrator', 'Administrator', 'A school or district administrator who took part in the meeting.'),
    ('Counselor', 'Counselor', 'A school counselor who took part in the meeting.'),
    ('Father', 'Father', 'The student''s father, who took part in the meeting.'),
    ('Mother', 'Mother', 'The student''s mother, who took part in the meeting.'),
    ('Other Representative', 'Other Representative', 'A person other than a parent or guardian who represented the student in the meeting.'),
    ('Parent/Step-Parent/Guardian', 'Parent/Step-Parent/Guardian', 'A parent, step-parent, or legal guardian of the student who took part in the meeting.'),
    ('Student', 'Student', 'The student the graduation plan is for.'),
    ('Teacher', 'Teacher', 'A teacher who took part in the meeting.'),
    ('Other', 'Other', 'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/ParticipantTypeDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.ParticipantTypeDescriptor (ParticipantTypeDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/ParticipantTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.ParticipantTypeDescriptor x WHERE x.ParticipantTypeDescriptorId = d.DescriptorId);

-- ParticipationMethodDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/ParticipationMethodDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.ParticipationMethodDescriptor'
FROM (VALUES
    ('Email', 'Email', 'The participant took part by email.'),
    ('In Person', 'In Person', 'The participant attended the meeting in person.'),
    ('Online', 'Online', 'The participant took part online, without a live video connection.'),
    ('Telephone', 'Telephone', 'The participant took part by telephone.'),
    ('Video Conference', 'Video Conference', 'The participant took part by live video conference.'),
    ('Other', 'Other', 'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/ParticipationMethodDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.ParticipationMethodDescriptor (ParticipationMethodDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/ParticipationMethodDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.ParticipationMethodDescriptor x WHERE x.ParticipationMethodDescriptorId = d.DescriptorId);

-- PlanChoiceTypeDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/PlanChoiceTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.PlanChoiceTypeDescriptor'
FROM (VALUES
    ('Academy', 'Academy', 'A school academy or small learning community the student chose.'),
    ('Career Cluster', 'Career Cluster', 'A broad group of related occupations and industries, such as Health Science.'),
    ('CTE Plan', 'CTE Plan', 'A career and technical education program of study.'),
    ('Local Opportunity', 'Local Opportunity', 'A program or opportunity offered by the local school or district.'),
    ('Major', 'Major', 'A focused area of study within a career cluster, such as Sports Medicine.'),
    ('Postsecondary Plan', 'Postsecondary Plan', 'What the student plans to do after high school, such as attend a four-year college.'),
    ('Scholarship', 'Scholarship', 'A scholarship the student plans to pursue.'),
    ('Seal', 'Seal', 'A diploma seal or endorsement the student plans to earn.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/PlanChoiceTypeDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.PlanChoiceTypeDescriptor (PlanChoiceTypeDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/PlanChoiceTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.PlanChoiceTypeDescriptor x WHERE x.PlanChoiceTypeDescriptorId = d.DescriptorId);

-- PlanDesignationDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/PlanDesignationDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.PlanDesignationDescriptor'
FROM (VALUES
    ('Alternative', 'Alternative', 'An alternative graduation plan that the student may follow instead of the primary plan.'),
    ('Primary', 'Primary', 'The graduation plan the student is primarily following.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/PlanDesignationDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.PlanDesignationDescriptor (PlanDesignationDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/PlanDesignationDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.PlanDesignationDescriptor x WHERE x.PlanDesignationDescriptorId = d.DescriptorId);

-- PlanGoalTypeDescriptor
INSERT INTO edfi.Descriptor (Namespace, CodeValue, ShortDescription, Description, Discriminator)
SELECT 'uri://ed-fi.org/PlanGoalTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, 'edfi.PlanGoalTypeDescriptor'
FROM (VALUES
    ('Academic Goal', 'Academic Goal', 'A goal related to the student''s academic achievement.'),
    ('Career Goal', 'Career Goal', 'A goal related to the student''s future career, such as Veterinarian.'),
    ('Postsecondary Goal', 'Postsecondary Goal', 'A goal related to what the student plans to do after high school.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM edfi.Descriptor d WHERE d.Namespace = 'uri://ed-fi.org/PlanGoalTypeDescriptor' AND d.CodeValue = v.CodeValue);

INSERT INTO edfi.PlanGoalTypeDescriptor (PlanGoalTypeDescriptorId)
SELECT d.DescriptorId
FROM edfi.Descriptor d
WHERE d.Namespace = 'uri://ed-fi.org/PlanGoalTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM edfi.PlanGoalTypeDescriptor x WHERE x.PlanGoalTypeDescriptorId = d.DescriptorId);

COMMIT;
