# Specs 2: Data model for purchase of Vita-Pilot in VitaSpace

## 1. Requirements
Vita-Pilot can be purchased in the web VitaSpace. Here are some specifications about the purchase:
1. The business model defines the Vita-Pilot app as free, with revenue generated through the sale of transformation programs; therefore, every fitness program, improv program, or improv path must include a field to record its price.
2. The Vita-Pilot app will be available for free download from Google Play, the Apple Store, and the VitaSpace website, but we will make availabel for free some  transformation programs (Improv Program), so the data model needs fields to indicate whether a transformation program is free or was purchased.
3. Users can visit the VitaSpace website to purchase transformation programs (fitness programs, improv programs, or improv paths of any dimension) for themselves or as gifts. Since these programs must be downloaded to the Vita-Pilot app, the data model requires a field to distinguish between improvement programs received as a gift from the one that were purchased by the user for himself.
4. When a user purchases a transformation program on the VitaSpace website, the system must record the end user's email address (the person who will actually use the program) and generate an activation code. This code should be sent to the end user's email; the user must then enter the code into the mobile app to begin downloading the content. Consequently, every purchase requires the generation of an activation code for the recipient. When the user attempts to download the content to the mobile app, the app should send to supabase the activation code along with the user's email to verify that is a valid request, and the content will download only after the validation.                                                                       5. Each transformation program will include at least one basic tracking module to register progress metrics during the improvement program; however, users will be able to purchase additional tracking modules and attach them to any of their transformation programs. Therefore, each tracking module must be identified as either a free included module or an additional purchased one, and inside the mobile App the data model should mark which improvement programs can use the tracking modules to register the progress.
6. Once users have downloaded the app, they can browse to see other available transformation programs of their interest (covering any of the dimensions) or any additional tracking modules, and if the user decides to purchase it,  he needs to go to the web of VitaSpace to buy it, and after adquiring it, add a purchase code to request the download of the specific content of the transformation program.

## 2. Proposal to implement: 
Inside the file "ImplemPlan20261002.md" are the details of the implementation plan.


## 3. Summary of the Implementation: 
Here is what was built on October 2nd to implement the above features:

- Web-Only Store (Reader App Model): Mobile app avoids in-app purchases completely; users unlock content using "Activation Codes" purchased on the website.
- Catalog Standardization: Master content tables in Supabase were renamed to include a catalog_ prefix (e.g., catalog_fitness_programs) and a price field was added.
- User Ownership Standardization: User tables (user_fitness_programs, etc.) were updated to use BIGINT IDs and an acquisition_type field was added to track how content was obtained (e.g., 'purchased', 'gifted').
- Activation Code Backend: Added an activation_codes table and a redeem_activation_code RPC (Postgres function) in Supabase to securely validate codes and grant content access.
- App Data Models: Updated Dart models to match the new schema (adding price, acquisitionType, and adjusting to new catalog names).
- Redemption UI: Built UI components to hide store pricing and display an input field for users to enter and redeem activation codes.
- Sync vs. Storefront Split: Changed the app logic so that normal syncing only downloads a user's owned content, while browsing for new content dynamically fetches the full catalog from Supabase.


## 4. Some questions about the Implementation: 
- Question: According with the current definition of the data model of Dart data classes "user_fitness_program.dart", "user_improv_path.dart" , and "user_improv_program.dart" , and also according with the current code that is executed when the user press over the icon "Descargar de Supabase (simulacion)" that is located in the option "Settings" , please tell me: Which is the purpose of the tables "user_fitness_program", "user_improv_path" , and "user_improv_program" that are in Supabase ?
- Answer:  Based on the data models, the implementation plan, and the `simulateSupabaseSync` method, the tables `user_fitness_program`, `user_improv_path`, and `user_improv_program` in Supabase serve as **User Ownership and Access Tracking Tables**.

Specifically, their purpose is to:
1. **Link Users to Content:** Act as a bridge between the authenticated user and the master catalog of programs (`catalog_fitness_programs`, etc.).
2. **Track Acquisition Rights:** Store *how* the user got the content via the `acquisition_type` field (e.g., `free_download`, `purchased`, `gifted`), which is necessary to hide/show prices or lock/unlock content.
3. **Track Personal Timelines:** Store user-specific execution data, such as `start_date` and `final_date` for their personal journey through that program.
4. **Drive the Sync Process:** When you tap "Descargar de Supabase", the app queries these tables to know exactly which programs the user owns, so it only downloads and saves locally the content they have unlocked.

