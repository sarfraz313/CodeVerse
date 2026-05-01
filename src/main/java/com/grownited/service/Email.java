package com.grownited.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import jakarta.mail.internet.MimeMessage;

@Service
public class Email {

    @Autowired
    private JavaMailSender mailSender;

    // ================================
    // EXISTING — WELCOME MAIL
    // ================================

    public void sendWelcomeMail(String toEmail, String firstName) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);
            helper.setFrom("sarfraz786choudhary@gmail.com");
            helper.setTo(toEmail);
            helper.setSubject("Welcome to CodeVerse 🚀");

            String htmlContent =
                    "<div style='font-family: Arial, sans-serif; background:#f4f6f9; padding:20px;'>"
                  + "  <div style='max-width:600px; margin:auto; background:white; border-radius:10px; overflow:hidden; box-shadow:0 4px 12px rgba(0,0,0,0.1);'>"
                  + "    <div style='background: linear-gradient(135deg, #4B49AC, #7DA7FB); padding:25px; text-align:center;'>"
                  + "      <h1 style='color:white; margin:0;'>Welcome to CodeVerse 🚀</h1>"
                  + "    </div>"
                  + "    <div style='padding:30px;'>"
                  + "      <h2 style='color:#333;'>Hello " + firstName + " 👋</h2>"
                  + "      <p style='color:#555; font-size:16px; line-height:1.6;'>"
                  + "        Thank you for registering on <b>CodeVerse</b>."
                  + "      </p>"
                  + "      <p style='color:#555; font-size:16px; line-height:1.6;'>"
                  + "        Your account has been created successfully. You can now login and start exploring hackathons, challenges, and opportunities."
                  + "      </p>"
                  + "      <div style='text-align:center; margin:30px 0;'>"
                  + "        <a href='http://localhost:9999/login' "
                  + "           style='display:inline-block; background:#4B49AC; color:white; padding:12px 28px; text-decoration:none; border-radius:6px; font-size:16px; font-weight:bold;'>"
                  + "           Login Now"
                  + "        </a>"
                  + "      </div>"
                  + "      <p style='color:#777; font-size:14px; text-align:center;'>"
                  + "        Or copy and paste this link in your browser:<br>"
                  + "        <a href='http://localhost:9999/login' style='color:#4B49AC;'>http://localhost:9999/login</a>"
                  + "      </p>"
                  + "      <p style='color:#999; font-size:13px; margin-top:25px;'>"
                  + "        If you did not create this account, please ignore this email."
                  + "      </p>"
                  + "    </div>"
                  + "    <div style='background:#f1f1f1; padding:15px; text-align:center;'>"
                  + "      <p style='margin:0; font-size:12px; color:#777;'>© 2026 CodeVerse. All rights reserved.</p>"
                  + "    </div>"
                  + "  </div>"
                  + "</div>";

            helper.setText(htmlContent, true);
            mailSender.send(message);

        } catch (Exception e) {
            System.out.println("Error sending welcome mail: " + e.getMessage());
        }
    }

    // ================================
    // NEW — TEAM INVITE MAIL
    // ================================

    public void sendTeamInviteMail(String toEmail, String invitedByName,
                                   String teamName, String roleTitle,
                                   Integer hackathonId) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);
            helper.setFrom("sarfraz786choudhary@gmail.com");
            helper.setTo(toEmail);
            helper.setSubject("🤝 You're invited to join team " + teamName + " on CodeVerse!");

            String hackathonInfo = (hackathonId != null)
                    ? "for <b>Hackathon #" + hackathonId + "</b>"
                    : "on CodeVerse";

            String role = (roleTitle != null && !roleTitle.isEmpty()) ? roleTitle : "Member";

            String htmlContent =
                    "<div style='font-family: Arial, sans-serif; background:#f4f6f9; padding:20px;'>"
                  + "  <div style='max-width:600px; margin:auto; background:white; border-radius:10px; overflow:hidden; box-shadow:0 4px 12px rgba(0,0,0,0.1);'>"

                  + "    <div style='background: linear-gradient(135deg, #4B49AC, #7DA7FB); padding:25px; text-align:center;'>"
                  + "      <h1 style='color:white; margin:0;'>CodeVerse 🚀</h1>"
                  + "      <p style='color:rgba(255,255,255,0.85); margin:6px 0 0; font-size:15px;'>Team Invitation</p>"
                  + "    </div>"

                  + "    <div style='padding:30px;'>"
                  + "      <h2 style='color:#333; margin-top:0;'>You've been invited! 🎉</h2>"

                  + "      <p style='color:#555; font-size:16px; line-height:1.6;'>"
                  + "        <b>" + invitedByName + "</b> has invited you to join team "
                  + "        <b style='color:#4B49AC;'>" + teamName + "</b> " + hackathonInfo + " "
                  + "        as a <b>" + role + "</b>."
                  + "      </p>"

                  + "      <div style='background:#f0efff; border-left:4px solid #4B49AC; padding:14px 18px; border-radius:6px; margin:20px 0;'>"
                  + "        <p style='margin:0; color:#4B49AC; font-size:14px;'>"
                  + "          Log in to your CodeVerse account and go to <b>My Team</b> to accept or decline this invite."
                  + "        </p>"
                  + "      </div>"

                  + "      <div style='text-align:center; margin:30px 0;'>"
                  + "        <a href='http://localhost:9999/participant/team' "
                  + "           style='display:inline-block; background:#4B49AC; color:white; padding:13px 32px; "
                  + "                  text-decoration:none; border-radius:6px; font-size:16px; font-weight:bold;'>"
                  + "           View Team Invite →"
                  + "        </a>"
                  + "      </div>"

                  + "      <p style='color:#777; font-size:14px; text-align:center;'>"
                  + "        Don't have an account? "
                  + "        <a href='http://localhost:9999/register' style='color:#4B49AC;'>Register here</a> "
                  + "        using this email address."
                  + "      </p>"

                  + "      <p style='color:#999; font-size:13px; margin-top:25px;'>"
                  + "        If you weren't expecting this invite, you can safely ignore this email."
                  + "      </p>"
                  + "    </div>"

                  + "    <div style='background:#f1f1f1; padding:15px; text-align:center;'>"
                  + "      <p style='margin:0; font-size:12px; color:#777;'>© 2026 CodeVerse. All rights reserved.</p>"
                  + "    </div>"
                  + "  </div>"
                  + "</div>";

            helper.setText(htmlContent, true);
            mailSender.send(message);

        } catch (Exception e) {
            System.out.println("Error sending team invite mail: " + e.getMessage());
        }
    }
}
