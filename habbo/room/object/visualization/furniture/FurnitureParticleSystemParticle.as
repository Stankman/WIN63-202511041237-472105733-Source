package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.utils.IGraphicAsset;
   import flash.geom.Vector3D;
   
   public class FurnitureParticleSystemParticle
   {
      
      private var _SafeStr_2146:Number;
      
      private var _SafeStr_2143:Number;
      
      private var _SafeStr_2142:Number;
      
      private var _SafeStr_7783:Number;
      
      private var _SafeStr_7819:Number;
      
      private var _SafeStr_7779:Number;
      
      private var _SafeStr_7282:Boolean = false;
      
      private var _SafeStr_3136:Vector3D;
      
      private var _SafeStr_3595:int = 0;
      
      private var _lifeTime:int;
      
      private var _SafeStr_8542:Boolean = false;
      
      private var _SafeStr_8241:Boolean = false;
      
      private var _fadeTime:Number;
      
      private var _SafeStr_7861:Number = 1;
      
      private var _SafeStr_6788:Array;
      
      public function FurnitureParticleSystemParticle()
      {
         super();
      }
      
      public function get fade() : Boolean
      {
         return _SafeStr_8241;
      }
      
      public function get alphaMultiplier() : Number
      {
         return _SafeStr_7861;
      }
      
      public function get direction() : Vector3D
      {
         return _SafeStr_3136;
      }
      
      public function get age() : int
      {
         return _SafeStr_3595;
      }
      
      public function init(param1:Number, param2:Number, param3:Number, param4:Vector3D, param5:Number, param6:Number, param7:int, param8:Boolean = false, param9:Array = null, param10:Boolean = false) : void
      {
         _SafeStr_2146 = param1;
         _SafeStr_2143 = param2;
         _SafeStr_2142 = param3;
         _SafeStr_3136 = new Vector3D(param4.x,param4.y,param4.z);
         _SafeStr_3136.scaleBy(param5);
         _SafeStr_7783 = _SafeStr_2146 - _SafeStr_3136.x * param6;
         _SafeStr_7819 = _SafeStr_2143 - _SafeStr_3136.y * param6;
         _SafeStr_7779 = _SafeStr_2142 - _SafeStr_3136.z * param6;
         _SafeStr_3595 = 0;
         _SafeStr_7282 = false;
         _lifeTime = param7;
         _SafeStr_8542 = param8;
         _SafeStr_6788 = param9;
         _SafeStr_8241 = param10;
         _SafeStr_7861 = 1;
         _fadeTime = 0.5 + Math.random() * 0.5;
      }
      
      public function update() : void
      {
         _SafeStr_3595 = _SafeStr_3595 + 1;
         if(_SafeStr_3595 == _lifeTime)
         {
            ignite();
         }
         if(_SafeStr_8241)
         {
            if(_SafeStr_3595 / _lifeTime > _fadeTime)
            {
               _SafeStr_7861 = (_lifeTime - _SafeStr_3595) / (_lifeTime * (1 - _fadeTime));
            }
         }
      }
      
      public function getAsset() : IGraphicAsset
      {
         if(_SafeStr_6788 && _SafeStr_6788.length > 0)
         {
            return _SafeStr_6788[_SafeStr_3595 % _SafeStr_6788.length];
         }
         return null;
      }
      
      protected function ignite() : void
      {
      }
      
      public function get isEmitter() : Boolean
      {
         return _SafeStr_8542;
      }
      
      public function get isAlive() : Boolean
      {
         return _SafeStr_3595 <= _lifeTime;
      }
      
      public function dispose() : void
      {
         _SafeStr_3136 = null;
      }
      
      public function get x() : Number
      {
         return _SafeStr_2146;
      }
      
      public function get y() : Number
      {
         return _SafeStr_2143;
      }
      
      public function get z() : Number
      {
         return _SafeStr_2142;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_2146 = param1;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_2143 = param1;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_2142 = param1;
      }
      
      public function get lastX() : Number
      {
         return _SafeStr_7783;
      }
      
      public function set lastX(param1:Number) : void
      {
         _SafeStr_7282 = true;
         _SafeStr_7783 = param1;
      }
      
      public function get lastY() : Number
      {
         return _SafeStr_7819;
      }
      
      public function set lastY(param1:Number) : void
      {
         _SafeStr_7282 = true;
         _SafeStr_7819 = param1;
      }
      
      public function get lastZ() : Number
      {
         return _SafeStr_7779;
      }
      
      public function set lastZ(param1:Number) : void
      {
         _SafeStr_7282 = true;
         _SafeStr_7779 = param1;
      }
      
      public function get hasMoved() : Boolean
      {
         return _SafeStr_7282;
      }
      
      public function toString() : String
      {
         return [_SafeStr_2146,_SafeStr_2143,_SafeStr_2142].toString();
      }
      
      public function copy(param1:FurnitureParticleSystemParticle, param2:Number) : void
      {
         _SafeStr_2146 = param1._SafeStr_2146 * param2;
         _SafeStr_2143 = param1._SafeStr_2143 * param2;
         _SafeStr_2142 = param1._SafeStr_2142 * param2;
         _SafeStr_7783 = param1._SafeStr_7783 * param2;
         _SafeStr_7819 = param1._SafeStr_7819 * param2;
         _SafeStr_7779 = param1._SafeStr_7779 * param2;
         _SafeStr_7282 = param1.hasMoved;
         _SafeStr_3136 = param1._SafeStr_3136;
         _SafeStr_3595 = param1._SafeStr_3595;
         _lifeTime = param1._lifeTime;
         _SafeStr_8542 = param1._SafeStr_8542;
         _SafeStr_8241 = param1._SafeStr_8241;
         _fadeTime = param1._fadeTime;
         _SafeStr_7861 = param1._SafeStr_7861;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2142 = "_-6F"
 * @identifier _SafeStr_2143 = "_-35"
 * @identifier _SafeStr_2146 = "_-B2y"
 * @identifier _SafeStr_3136 = "_-d1l"
 * @identifier _SafeStr_3595 = "_-SQ"
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_7282 = "_-e1D"
 * @identifier _SafeStr_7779 = "_-42j"
 * @identifier _SafeStr_7783 = "_-I2y"
 * @identifier _SafeStr_7819 = "_-918"
 * @identifier _SafeStr_7861 = "_-715"
 * @identifier _SafeStr_8241 = "_-r1r"
 * @identifier _SafeStr_8542 = "_-z1x"
 */
