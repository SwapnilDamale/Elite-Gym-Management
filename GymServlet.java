import java.io.IOException;
import java.util.Cookie;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/GymServlet")
public class GymServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String errorMessage = "";
        String nameVal = request.getParameter("name");
        String ageVal = request.getParameter("age");
        String mobileVal = request.getParameter("mobile");
        String emailVal = request.getParameter("email");
        String planVal = request.getParameter("plan");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String loginTime = String.valueOf(new java.util.Date());
        
        boolean isValid = true;
        
        // Validate Name
        if (nameVal == null || !nameVal.matches("^[A-Za-z ]+$")) {
            errorMessage = "Invalid Name";
            isValid = false;
        }
        
        // Validate Mobile
        if (mobileVal == null || !mobileVal.matches("^[0-9]{10}$")) {
            errorMessage = "Invalid Mobile";
            isValid = false;
        }
        
        // Validate Plan
        if (planVal == null || planVal.isEmpty()) {
            errorMessage = "Select Membership Plan";
            isValid = false;
        }
        
        // Validate Password
        if (password == null || password.length() < 6) {
            errorMessage = "Password must be at least 6 characters";
            isValid = false;
        } else if (confirmPassword == null || !password.equals(confirmPassword)) {
            errorMessage = "Passwords do not match";
            isValid = false;
        }
        
        if (isValid) {
            // Create Session
            HttpSession session = request.getSession();
            session.setAttribute("username", nameVal);
            session.setAttribute("age", ageVal);
            session.setAttribute("mobile", mobileVal);
            session.setAttribute("email", emailVal);
            session.setAttribute("plan", planVal);
            session.setAttribute("loginTime", loginTime);
            
            // Create Cookie
            Cookie userCookie = new Cookie("GymUser", nameVal);
            userCookie.setMaxAge(60 * 60);
            response.addCookie(userCookie);
            
            response.sendRedirect("dashboard.jsp?success=true");
        } else {
            // Forward back to registration with error
            request.setAttribute("errorMessage", errorMessage);
            request.setAttribute("nameVal", nameVal);
            request.setAttribute("ageVal", ageVal);
            request.setAttribute("mobileVal", mobileVal);
            request.setAttribute("emailVal", emailVal);
            request.setAttribute("planVal", planVal);
            request.getRequestDispatcher("gymRegistration.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("gymRegistration.jsp");
    }
}
