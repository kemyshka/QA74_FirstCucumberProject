package com.ilcarro.stepDefinitions;

import com.ilcarro.pages.HomePage;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;

import static com.ilcarro.pages.BasePage.driver;

public class HomePageSteps {

    HomePage home;
    @Given("User launches Chrome browser")
    public void launch_Chrome_browser(){
        home=new HomePage(driver);
        home.launchBrowser();
    }
    @When("User opens ilcarro HomePage")
    public void open_ilcarro_HomePage(){
        home.openUrl();
    }
    @When("User verifies HomePage title is displayed")
    public void verify_HomePage_title(){
        new HomePage(driver).isHomePageTitleDisplayed();
    }
    @And("User close browser")
    public void quit_browser(){
        new HomePage(driver).quitBrowser();
    }

}
