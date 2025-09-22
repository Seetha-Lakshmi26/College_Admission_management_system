<?php
include 'database.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST["name"];
    $dob = $_POST["dob"];
    $email = $_POST["email"];
    $phone = $_POST["phone"];
    $course_id = $_POST["course"];
    
    $sql = "INSERT INTO students (name, dob, email, phone, address, gender) 
            VALUES ('$name', '$dob', '$email', '$phone', 'Not Provided', 'Not Provided')";

    if ($conn->query($sql) === TRUE) {
        $student_id = $conn->insert_id;
        $admission_sql = "INSERT INTO admissions (student_id, course_id, admission_date, status) 
                          VALUES ('$student_id', '$course_id', NOW(), 'pending')";
        if ($conn->query($admission_sql) === TRUE) {
            echo "Admission request submitted!";
        } else {
            echo "Error: " . $conn->error;
        }
    } else {
        echo "Error: " . $conn->error;
    }

    $conn->close();
}
?>
