using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography;
using System.Security.Policy;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using BCrypt.Net;
using DotNetEnv;


namespace WindowsFormsFranceMobilier
{
    /// <summary>
    /// Formulaire de connexion à l'application FranceMobilier.
    /// Permet à un utilisateur de se connecter avec son login et mot de passe.
    /// Gère l'authentification et l'ouverture du menu principal.
    /// </summary>
    public partial class Fm_Login : Form
    {
        /// <summary>
        /// Indique si l'utilisateur quitte l'application via la croix.
        /// </summary>
        bool flagQuitter = true;

        /// <summary>
        /// Initialise le formulaire de connexion.
        /// Configure le champ mot de passe pour masquer les caractères.
        /// </summary>
        public Fm_Login()
        {
            // pour le fichier .env - pour ne plus afficher le mot de passe dans le repo
            Env.Load();

            InitializeComponent();

            // Utilisation de l'astérisque comme caractère affiché lors de la saisie du mot de passe
            tbPassword.PasswordChar = '*';
        }



        /// <summary>
        /// Gestionnaire de l'événement clic sur le bouton "Se connecter".
        /// Vérifie le login et le mot de passe saisis.
        /// Si la connexion est réussie, ouvre le menu principal et ferme le formulaire de login.
        /// </summary>
        /// <param name="sender">Objet ayant déclenché l'événement.</param>
        /// <param name="e">Arguments de l'événement.</param>
        ///
        private void btConnecter_Click(object sender, EventArgs e)
        {
            try
            {
                //créer un mot de passe BCrypt 
                    //string motDePasseClair = "abcd";
                   // string hash = BCrypt.Net.BCrypt.HashPassword(motDePasseClair); 

                bool connecte = false;

                // pour ne plus afficher le mot sde passe ddans le repo
                string password = Env.GetString("FM_DB_PASSWORD");

                if (string.IsNullOrEmpty(password))
                {
                    MessageBox.Show("Mot de passe DB manquant (.env)");
                    return;
                }

                string connectionString =
                    $"Server=.;Database=FranceMobilier;User Id=fm_login;Password={password};";

                Program.maConnexion = ConnexionBdd.GetDBConnection(connectionString);
                Program.maConnexion.Open(); //connexionà la base 

                string req = "SELECT * FROM employe";

                SqlCommand command = new SqlCommand();
                command.Connection = Program.maConnexion; // On établit la connexion de la commande.
                command.CommandText = req;

                SqlDataReader reader = command.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        int indiceLogin = reader.GetOrdinal("emp_login");
                        int indiceMdp = reader.GetOrdinal("emp_password");
                        int indiceId = reader.GetOrdinal("emp_id");
                        int id = reader.GetInt32(indiceId);
                        string login = reader.GetString(indiceLogin);
                        string mdp = reader.GetString(indiceMdp);// hash BCrypt


                        if (tbLogin.Text == login && BCrypt.Net.BCrypt.Verify(tbPassword.Text, mdp))
                        {
                            connecte = true;

                            reader.Close();

                            Modele_Employe modeleEmploye = new Modele_Employe();
                            Program.employe = modeleEmploye.GetEmploye(id);

                            break;
                        }
                    }
                }
                if (!connecte)
                {
                    tbPassword.Clear();
                    MessageBox.Show("Erreur : identifiant ou mot de passe incorrect.", "Erreur", MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
                else //On se connecte à la BDD avec le rôle de l'utilisateur et on passe au menu
                {
                    try
                    {

                        Program.maConnexion.Close(); //Fermeture de la connexion login

                        connectionString = $"Server=.;Database=FranceMobilier;User Id={Program.employe.GetFonction()};Password={password};";

                        Program.maConnexion = ConnexionBdd.GetDBConnection(connectionString); //Connexion à la base SQL Server avec le profil de l'utilisateur
                        Program.maConnexion.Open(); //Ouverture de la connexion

                        Fm_Menu menu = new Fm_Menu();
                        flagQuitter = false; //L'utilisateur n'a pas cliqué sur la croix - on ne quitte pas l'application
                        menu.Show();    //On ouvre le menu
                        Close();    //On ferme le formulaire

                    }
                    catch (Exception exception)
                    {
                        MessageBox.Show("Erreur d'accès à la base de données.\n" + exception.Message, "Erreur", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    }
                }                           
            }
            catch (Exception exception)
            {
                MessageBox.Show("Erreur d'accès à la base de données.\n" + exception.Message, "Erreur", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        /// <summary>
        /// Gestionnaire de l'événement de fermeture du formulaire.
        /// Si l'utilisateur ferme la fenêtre via la croix, quitte l'application.
        /// </summary>
        /// <param name="sender">Objet ayant déclenché l'événement.</param>
        /// <param name="e">Arguments de l'événement de fermeture.</param>
        private void Fm_Login_FormClosing(object sender, FormClosingEventArgs e)
        {
            //L'utilisateur a cliqué sur la croix
            if (flagQuitter)
            {
                Application.Exit();
            }
        }

        private void tbPassword_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
