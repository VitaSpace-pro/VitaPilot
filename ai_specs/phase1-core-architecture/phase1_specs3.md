# Specs 3: Flows and Data model for adquisition of Life System or purchase of an improvement program

## 1. Overview
Life System and its tranformational programs can be obtained in any App store or in the web of LifeSpace. Here are some specifications about the adquisition process:
1. The Life System app will be available for free download from Google Play, the Apple Store, and also in the LifeSpace website, and we will make available for free some  transformation programs (Improv-Programs, or Improv-paht or fitness-program), so the data model in Supabase needs fields to indicate whether a transformation program is free or was purchased --> this should be implemented in the user's tables, to know which transformation programs the user obtained free, or was purchased, or was given to him as a gift.  This was already implemented, adding a field named "`acquisition_type TEXT` (e.g., 'free', 'purchased', 'gifted'), to every user table (e.g.  user_improv_program, user_improv_path, user_fitness_program) in Supabase.
2. Currently we do not have in Supabase a table to store the users, so, we need to create one with name "End_users", with at least the following fields: UUId, first_name, last_name, user_prototype, email, password, country, language, created_at; user_prototype will be a code to help clasify the type of user.  It is like having diferent versions of the "Buyer Persona". Therefore, we need other table to have different types of BuyerPersona.


## 2. Life System Acquisition Process:

### 2.1. Acquiring the app from an app store (free):
When the user downloads the Life System App from Google Play or Apple Store or from the LifeSpace website, and opens it for the first time, it will contain only a few free motivational cards. Consequently, the content within each sub-app and its respective screens should appear empty, with the exception of the "Teachings" screen in Life-Metal, which should display the motivational cards; everything else should appear blank.

### 2.2. Process for purchasing an improvement program in Life-Space:
For the four workflows described below, the LifeSpace website requires the implementation of login, shopping cart, and payment functionalities. While this implementation will occur in a later phase, the current phase requires defining the necessary Supabase tables and their fields, as well as populating certain tables with simulated purchase data for testing purposes.

A user may purchase an improvement program for himself or as a gift for someone else. The workflows for both scenarios are described below:

**Flow 1**: User purchases one or more improvement programs for himself:
1. The user visits the LifeSpace website, browses the site, reads about the transformation programs' features and benefits, and selects a program.
2. The user clicks "Buy for myself." A questionnaire appears to identify the end-user's characteristics (determining the user prototype and enabling personalization based on the responses). The user is asked to provide their email address to receive the program activation code.
3. The user completes the payment (if not already logged in, an account is created). The system stores the following data in the `End_Users` table in Supabase: first name, last name, email, end-user prototype code, and the ID of the purchased program.
4. An activation code for the purchased program is also generated and saved in the respective table `user_improv_program`, `user_improv_path`, or `user_fitness_program`,or in the `activation_codes` table; the `acquisition_type` field ("purchased") must also be stored in the respective table (`user_improv_program`, `user_improv_path`, or `user_fitness_program`).
5. The activation code and the App download link are sent to the user's email address.

This same Flow 1 applies in the following cases: a user makes a purchase for himself for the first time (when he does not yet have an account) and when the same  user makes a purchase for himself on subsequent occasions (when he already have an account).

**Flow 2**: User purchases one or more improvement programs for another person:
1. The user visits the LifeSpace website, browses, reads about the transformation programs' features and benefits, and selects a program.
2. The user clicks "Buy as a gift" --> a questionnaire appears to identify the end user's characteristics (to determine the user profile/prototype and offer personalization based on the questionnaire responses); the end user's email is requested, with a notification stating it will be used to send him the program activation code.
3. The user makes the payment (if the user was not logged in, an account is created); the system stores the logged-in user's email, password, and purchased program ID in the Supabase "Buyers" table. Additionally, the system stores the end user's first name, last name, email (using the end user's email address), end user profile/prototype code, and purchased program ID in the "end_users" table.
4. An activation code for the purchased program is also generated and saved in the respective table `user_improv_program`, `user_improv_path`, or `user_fitness_program` , or in the `activation_codes` table. The acquisition type field (gifted) must also be stored in the corresponding table: “user_improv_program,” “user_improv_path,” or “user_fitness_program.”
5. An activation code and the app download link are sent to the end user's email.

This same Flow 2 applies in the following cases: a user purchases for another person for the first time (when he does not yet have an account), and in subsequent instances where the same user purchases for another person but already has an account.

Flows 1 and 2 require a pre-existing table containing different end-user personas (i.e. buyer personas); The table to clasify the end-user in a model of BuyerPersona must include, at a minimum: gender, age range, country, language, race, and religion. Of fhose fields listed, only gender and age range are mandatory.

**Free downloads**: Since we plan to offer some improvement programs for free, the following flows (3 and 4) are required:

**Flow 3**: User downloads an improvement program for himself for free:
This flow follows the same steps as Flow 1, except that the payment form is not shown, and the “acquisition_type” field in the corresponding table (“user_improv_program”, “user_improv_path”, or “user_fitness_program”) must be saved with the value “free”.

**Flow 4**: User downloads an improvement program for free to gift it to someone else:
This flow follows the same steps as Flow 2, except that the payment form is not shown, and the “acquisition_type” field in the corresponding table (“user_improv_program”, “user_improv_path”, or “user_fitness_program”) must be saved with the value “free”.


**Subscriptions**: Since we also plan to have subscription-based users, the following flows are required:

**Flow 5**: User purchases a Pro subscription for himself:
With the Pro subscription, the user is entitled to run up to 3 improvement programs simultaneously on their mobile device. The definition of Flow 5 is pending.

**Flow 6**: User purchases a Premium subscription for himself:
With the Premium subscription, the user is entitled to run up to 6 improvement programs simultaneously on his mobile device, or 3 programs for himself and give 3 programs as a gift to others. The definition of Flow 6 is pending.


**3. Opening the App for the first time:**
During onboarding, the user is asked for his email and whether they have an activation code for an improvement program. If they do, after entering it, the system must check Supabase to verify if the code is valid. If valid, the download of that improvement program's content must begin, and a local table named "MyPrograms" must be created to store for each dimension and category, which improvement programs the user has and which tracking modules are included for free with those programs.
Additionally, a separate local table must be created for each improvement program the user possesses to store that program's specific content; each of these tables must be named "Program[ProgramID]" (where [ProgramID] is the ID code of the program the user adquired or received as a gift and whose content is being stored).
Once onboarding is complete, a flag must be saved to indicate that onboarding has been made.

**4. Opening the App after Onboarding:**
When the user reopens the application, the system must first read the onboarding flag to determine if onboarding has already been completed. If so, it must first read the "MyPrograms" local table to identify which programs the user has, and then read the specific content for each program from the "Program[ProgramID]" local tables (one independent table per program owned by the user). Upon reading these tables, the table fields must be mapped to the corresponding Dart data classes so that the correct data can be loaded onto each screen in the user interface, for example: in the Fitness sub-app's Dashboard, the system should load the fitness programs the user has active and display the workouts included in each program. 