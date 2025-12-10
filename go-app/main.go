// Damn Vulnerable SCA - Go Application
// DO NOT USE IN PRODUCTION - Contains deliberately vulnerable dependencies
package main

import (
	"fmt"
	"net/http"

	"github.com/dgrijalva/jwt-go"
	"github.com/gin-gonic/gin"
	jsoniter "github.com/json-iterator/go"
	"github.com/sirupsen/logrus"
	"golang.org/x/crypto/bcrypt"
	"gopkg.in/yaml.v2"
)

// Config represents application configuration
type Config struct {
	Port     int    `yaml:"port"`
	Secret   string `yaml:"secret"`
	Database string `yaml:"database"`
}

func main() {
	// Initialize logger (CVE potential in older versions)
	log := logrus.New()
	log.Info("Starting Damn Vulnerable SCA Go App")

	// Parse YAML config (CVE-2021-38561 - gopkg.in/yaml.v2)
	configData := []byte(`
port: 8080
secret: insecure-secret
database: postgres://user:pass@localhost/db
`)
	var config Config
	if err := yaml.Unmarshal(configData, &config); err != nil {
		log.Fatal("Failed to parse config")
	}

	// Use bcrypt (CVE-2020-29652 in older golang.org/x/crypto)
	hashedPassword, _ := bcrypt.GenerateFromPassword([]byte("password"), bcrypt.DefaultCost)
	log.Infof("Hashed password: %s", hashedPassword)

	// Use JWT (CVE-2020-26160 - github.com/dgrijalva/jwt-go)
	token := jwt.NewWithClaims(jwt.SigningMethodHS256, jwt.MapClaims{
		"user": "admin",
		"role": "superuser",
	})
	tokenString, _ := token.SignedString([]byte(config.Secret))
	log.Infof("JWT Token: %s", tokenString)

	// Use json-iterator
	json := jsoniter.ConfigCompatibleWithStandardLibrary
	data, _ := json.Marshal(map[string]string{"status": "vulnerable"})
	fmt.Println(string(data))

	// Start Gin server (CVE-2020-28483)
	r := gin.Default()

	r.GET("/", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"message": "Damn Vulnerable SCA - Go Edition",
			"warning": "This application contains known vulnerabilities",
		})
	})

	r.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"status": "ok"})
	})

	log.Infof("Starting server on port %d", config.Port)
	r.Run(fmt.Sprintf(":%d", config.Port))
}
