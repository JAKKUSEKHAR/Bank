package com.pentagon.model;

public class AccountUser {
	private static int id;
	private static String name;
	private static String pass;
	private static String email;
	private static long phone;
	private static double balance;
	public static int getId() {
		return id;
	}
	public static void setId(int id) {
		AccountUser.id = id;
	}
	public static double getBalance() {
		return balance;
	}
	public static void setBalance(double balance) {
		AccountUser.balance = balance;
	}
	public static String getName() {
		return name;
	}
	public static void setName(String name) {
		AccountUser.name = name;
	}
	public static String getPass() {
		return pass;
	}
	public static void setPass(String pass) {
		AccountUser.pass = pass;
	}
	public static String getEmail() {
		return email;
	}
	public static void setEmail(String email) {
		AccountUser.email = email;
	}
	public static long getPhone() {
		return phone;
	}
	public static void setPhone(long phone) {
		AccountUser.phone = phone;
	}	
}
