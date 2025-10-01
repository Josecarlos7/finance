<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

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
}
