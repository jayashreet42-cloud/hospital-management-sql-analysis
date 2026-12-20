--Display all patient records.

SELECT * FROM patients;

--Find the total number of patients.

SELECT COUNT(*) AS total_patients
FROM patients;

--Count visits by department.

SELECT department,COUNT(*) AS visit_count
FROM hospital_visits
GROUP BY department
ORDER BY visit_count DESC

--Calculate total revenue by department.

SELECT department, SUM(billing_amount) AS total_revenue
FROM hospital_visits
GROUP BY department
ORDER BY total_revenue DESC;

--Find the top 10 patients by total billing amount.

SELECT patients.patient_id, patients.patient_name, SUM(hospital_visits.billing_amount) AS total_billing
FROM patients 
JOIN hospital_visits 
   ON patients.patient_id = hospital_visits.patient_id
GROUP BY patients.patient_id, patients.patient_name
ORDER BY total_billing DESC
LIMIT 10;

-- Find the average waiting time for each department.

SELECT department,AVG(wait_time_minutes) AS average_wait_minutes
FROM hospital_visits
GROUP BY department
ORDER BY average_wait_minutes DESC;

--Count completed, cancelled, and admitted visits.

SELECT visit_status, COUNT(*) AS visit_count
FROM hospital_visits
WHERE visit_status IN ('Completed', 'Cancelled','Admitted') 
GROUP BY visit_status
ORDER BY visit_status;

--Find monthly visit volume.

SELECT DATE_TRUNC('month', visit_date)::date AS visit_month,
COUNT(*) AS visit_count
FROM hospital_visits
GROUP BY visit_month
ORDER BY visit_month;

--Find the most common diagnoses.

SELECT diagnosis, COUNT(*) AS visit_count
FROM hospital_visits
GROUP BY diagnosis
ORDER BY visit_count DESC;

--Join patients and visits to show patient name, department, and visit date.

SELECT patients.patient_name, hospital_visits.department, hospital_visits.visit_date
FROM patients
JOIN hospital_visits
  ON patients.patient_id = hospital_visits.patient_id
ORDER BY hospital_visits.visit_date;

--Find patients who have visited more than once.

SELECT patients.patient_id,patients.patient_name, COUNT(hospital_visits.visit_id) AS visit_count
FROM patients
JOIN hospital_visits
  ON patients.patient_id = hospital_visits.patient_id
GROUP BY patients.patient_id,patients.patient_name
HAVING COUNT(hospital_visits.visit_id) > 1
ORDER BY visit_count DESC;

--Compare payment methods by total billing amount.

SELECT payment_method, SUM(billing_amount) AS total_billing
FROM hospital_visits
GROUP BY payment_method
ORDER BY total_billing DESC;
