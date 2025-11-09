package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.habbo.avatar.animation._SafeCls_5989;
   import com.sulake.habbo.avatar.structure._SafeCls_5976;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   public interface _SafeCls_4301 extends IUnknown
   {
      
      function createAvatarImage(param1:String, param2:String, param3:String = null, param4:_SafeCls_4502 = null, param5:_SafeCls_5992 = null) : _SafeCls_5991;
      
      function get assets() : _SafeCls_55;
      
      function getFigureData() : _SafeCls_5976;
      
      function getFigureStringWithFigureIds(param1:String, param2:String, param3:Vector.<int>) : String;
      
      function isValidFigureSetForGender(param1:int, param2:String) : Boolean;
      
      function getMandatoryAvatarPartSetIds(param1:String, param2:int) : Array;
      
      function getAssetByName(param1:String) : IAsset;
      
      function get mode() : String;
      
      function set mode(param1:String) : void;
      
      function injectFigureData(param1:XML) : void;
      
      function createFigureContainer(param1:String) : _SafeCls_6023;
      
      function isFigureReady(param1:_SafeCls_6023) : Boolean;
      
      function downloadFigure(param1:_SafeCls_6023, param2:_SafeCls_4502) : void;
      
      function getAnimationManager() : _SafeCls_5989;
      
      function get events() : IEventDispatcher;
      
      function resetAssetManager() : void;
      
      function resolveClubLevel(param1:_SafeCls_6023, param2:String, param3:Array = null) : int;
      
      function getItemIds() : Array;
      
      function get effectMap() : Dictionary;
      
      function purgeAssets() : void;
      
      function get isReady() : Boolean;
      
      function resetAllCaches() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5976 = "_-M1T"
 * @identifier _SafeCls_5989 = "_-B1U"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_5992 = "_-D1S"
 * @identifier _SafeCls_6023 = "_-c17"
 */
