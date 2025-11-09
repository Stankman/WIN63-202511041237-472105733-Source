package com.sulake.habbo.avatar.geometry
{
   import flash.utils.Dictionary;
   
   public class AvatarSet
   {
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_8431:Dictionary;
      
      private var _SafeStr_9283:Array;
      
      private var _SafeStr_9597:Array;
      
      private var _isMain:Boolean;
      
      public function AvatarSet(param1:XML)
      {
         super();
         _SafeStr_2485 = String(param1.@id);
         var _loc3_:String = String(param1.@main);
         _isMain = _loc3_ == null ? false : Boolean(parseInt(_loc3_));
         _SafeStr_8431 = new Dictionary();
         _SafeStr_9283 = [];
         for each(var _loc6_ in param1.avatarset)
         {
            var _loc4_:AvatarSet = new AvatarSet(_loc6_);
            _SafeStr_8431[String(_loc6_.@id)] = null;
         }
         for each(var _loc2_ in param1.bodypart)
         {
            _SafeStr_9283.push(String(_loc2_.@id));
         }
         var _loc5_:Array = _SafeStr_9283.concat();
         for each(_loc4_ in _SafeStr_8431)
         {
            _loc5_ = _loc5_.concat(null.getBodyParts());
         }
         _SafeStr_9597 = _loc5_;
      }
      
      public function findAvatarSet(param1:String) : AvatarSet
      {
         if(param1 == _SafeStr_2485)
         {
            return this;
         }
         for each(var _loc2_ in _SafeStr_8431)
         {
            if(_loc2_.findAvatarSet(param1) != null)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getBodyParts() : Array
      {
         return _SafeStr_9597.concat();
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get isMain() : Boolean
      {
         if(_isMain)
         {
            return true;
         }
         for each(var _loc1_ in _SafeStr_8431)
         {
            if(_loc1_.isMain)
            {
               return true;
            }
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_8431 = "_-fs"
 * @identifier _SafeStr_9283 = "_-12i"
 * @identifier _SafeStr_9597 = "_-ka"
 */
