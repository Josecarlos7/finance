<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Tymon\JWTAuth\Contracts\JWTSubject;

class User extends Authenticatable implements JWTSubject
{
    use HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
    ];

    /**
     * Especificar la tabla
     */
    protected $table = 'users';

    /**
     * Especificar la clave primaria personalizada
     */
    protected $primaryKey = 'ID_USU';

    /**
     * Obtener el nombre de la columna para el email
     * ¡IMPORTANTE PARA AUTENTICACIÓN!
     */
    public function getEmailAttribute()
    {
        return $this->attributes['USU_USU'];
    }

    /**
     * Establecer el email (USU_USU)
     */
    public function setEmailAttribute($value)
    {
        $this->attributes['USU_USU'] = $value;
    }

    /**
     * Obtener el nombre de la columna del email para autenticación
     */
    public function getEmailForPasswordReset()
    {
        return $this->USU_USU;
    }

    /**
     * Get the identifier that will be stored in the subject claim of the JWT.
     */
    public function getJWTIdentifier()
    {
        return $this->getKey(); // Esto usará tu ID_USU automáticamente
    }

    /**
     * Return a key value array, containing any custom claims to be added to the JWT.
     */
    public function getJWTCustomClaims()
    {
        return [
            'USU_USU' => $this->USU_USU,
            'name' => $this->name,
            // Puedes agregar más datos aquí
        ];
    }
}
