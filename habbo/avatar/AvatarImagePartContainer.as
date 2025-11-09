package com.sulake.habbo.avatar
{
   import com.sulake.habbo.avatar.actions._SafeCls_6207;
   import com.sulake.habbo.avatar.structure.animation.AnimationFrame;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import flash.geom.ColorTransform;
   
   public class AvatarImagePartContainer
   {
      
      private var _SafeStr_9313:String;
      
      private var _SafeStr_8787:String;
      
      private var _SafeStr_9599:String;
      
      private var _SafeStr_3551:String;
      
      private var _color:IPartColor;
      
      private var _SafeStr_6788:Array;
      
      private var _action:_SafeCls_6207;
      
      private var _SafeStr_8292:Boolean;
      
      private var _SafeStr_10032:Boolean;
      
      private var _SafeStr_10039:ColorTransform;
      
      private var _SafeStr_9619:int;
      
      public function AvatarImagePartContainer(param1:String, param2:String, param3:String, param4:IPartColor, param5:Array, param6:_SafeCls_6207, param7:Boolean, param8:int, param9:String = "", param10:Boolean = false, param11:Number = 1)
      {
         super();
         _SafeStr_9313 = param1;
         _SafeStr_8787 = param2;
         _SafeStr_3551 = param3;
         _color = param4;
         _SafeStr_6788 = param5;
         _action = param6;
         _SafeStr_8292 = param7;
         _SafeStr_9619 = param8;
         _SafeStr_9599 = param9;
         _SafeStr_10032 = param10;
         _SafeStr_10039 = new ColorTransform(1,1,1,param11);
         if(_SafeStr_6788 == null)
         {
            _SafeCls_48.log("Null frame list");
         }
         if(_SafeStr_8787 == "ey")
         {
            _SafeStr_8292 = false;
         }
      }
      
      public function getFrameIndex(param1:int) : int
      {
         if(!_SafeStr_6788 || _SafeStr_6788.length == 0)
         {
            return 0;
         }
         var _loc2_:int = param1 % _SafeStr_6788.length;
         if(_SafeStr_6788[_loc2_] is AnimationFrame)
         {
            var _loc3_:AnimationFrame = _SafeStr_6788[_loc2_];
            return null.number;
         }
         return _loc2_;
      }
      
      public function getFrameDefinition(param1:int) : AnimationFrame
      {
         var _loc2_:int = param1 % _SafeStr_6788.length;
         if(_SafeStr_6788 && _SafeStr_6788.length > _loc2_)
         {
            if(_SafeStr_6788[_loc2_] is AnimationFrame)
            {
               return _SafeStr_6788[_loc2_] as AnimationFrame;
            }
         }
         return null;
      }
      
      public function getCacheableKey(param1:int) : String
      {
         var _loc3_:AnimationFrame = null;
         var _loc2_:int = param1 % _SafeStr_6788.length;
         if(_SafeStr_6788 && _SafeStr_6788.length > _loc2_)
         {
            if(_SafeStr_6788[_loc2_] is AnimationFrame)
            {
               _loc3_ = _SafeStr_6788[_loc2_] as AnimationFrame;
               return partId + ":" + _loc3_.assetPartDefinition + ":" + _loc3_.number;
            }
         }
         return partId + ":" + _loc2_;
      }
      
      public function get bodyPartId() : String
      {
         return _SafeStr_9313;
      }
      
      public function get partType() : String
      {
         return _SafeStr_8787;
      }
      
      public function get partId() : String
      {
         return _SafeStr_3551;
      }
      
      public function get color() : IPartColor
      {
         return _color;
      }
      
      public function get action() : _SafeCls_6207
      {
         return _action;
      }
      
      public function set isColorable(param1:Boolean) : void
      {
         _SafeStr_8292 = param1;
      }
      
      public function get isColorable() : Boolean
      {
         return _SafeStr_8292;
      }
      
      public function get paletteMapId() : int
      {
         return _SafeStr_9619;
      }
      
      public function get flippedPartType() : String
      {
         return _SafeStr_9599;
      }
      
      public function get isBlendable() : Boolean
      {
         return _SafeStr_10032;
      }
      
      public function get blendTransform() : ColorTransform
      {
         return _SafeStr_10039;
      }
      
      public function toString() : String
      {
         return [_SafeStr_9313,_SafeStr_8787,_SafeStr_3551].join(":");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_3551 = "_-WY"
 * @identifier _SafeStr_6788 = "_-V1k"
 * @identifier _SafeStr_8292 = "_-hN"
 * @identifier _SafeStr_8787 = "_-A2H"
 * @identifier _SafeStr_9313 = "_-o15"
 * @identifier _SafeStr_9599 = "_-f9"
 * @identifier _SafeStr_9619 = "_-E20"
 * @identifier _SafeStr_10032 = "_-F2K"
 * @identifier _SafeStr_10039 = "_-k8"
 */
