from django.db import models

class Telefono(models.Model):
    numero = models.CharField(max_length=15)

    def __str__(self):
        return self.numero

class Persona(models.Model):
    nombre = models.CharField(max_length=100)
    email = models.EmailField()
    telefonos = models.ManyToManyField(Telefono, blank=True)

    def __str__(self):
        return self.nombre
