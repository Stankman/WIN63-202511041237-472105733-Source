package com.sulake.habbo.game.snowwar.events
{
   import com.sulake.habbo.game.snowwar.arena._SafeCls_6194;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowBallGameObject;
   
   public class CreateSnowballEvent extends _SafeCls_6220
   {
      
      private var _snowBallGameObject:SnowBallGameObject;
      
      private var _SafeStr_7905:HumanGameObject;
      
      private var _SafeStr_3200:int;
      
      private var _SafeStr_3298:int;
      
      private var _SafeStr_3388:int;
      
      public function CreateSnowballEvent(param1:int, param2:HumanGameObject, param3:int, param4:int, param5:int)
      {
         super();
         this._snowBallGameObject = new SnowBallGameObject(param1);
         this._SafeStr_7905 = param2;
         this._SafeStr_3200 = param3;
         this._SafeStr_3298 = param4;
         this._SafeStr_3388 = param5;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _snowBallGameObject = null;
         _SafeStr_7905 = null;
      }
      
      public function set snowBallGameObject(param1:SnowBallGameObject) : void
      {
         this._snowBallGameObject = param1;
      }
      
      override public function apply(param1:_SafeCls_6194) : void
      {
         param1.addGameObject(_snowBallGameObject.gameObjectId,_snowBallGameObject);
         _snowBallGameObject.isActive = true;
         var _loc2_:int = _SafeStr_7905.currentLocation.x;
         var _loc3_:int = _SafeStr_7905.currentLocation.y;
         _snowBallGameObject.initialize(_loc2_,_loc3_,3000,_SafeStr_3388,_SafeStr_3200,_SafeStr_3298,_SafeStr_7905);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6194 = "_-lv"
 * @identifier _SafeCls_6220 = "_-Q1U"
 * @identifier _SafeStr_3200 = "_-h7"
 * @identifier _SafeStr_3298 = "_-jL"
 * @identifier _SafeStr_3388 = "_-w16"
 * @identifier _SafeStr_7905 = "_-I10"
 */
