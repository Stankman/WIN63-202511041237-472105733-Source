package com.sulake.habbo.avatar.actions
{
   public interface _SafeCls_6207
   {
      
      function get id() : String;
      
      function get state() : String;
      
      function get precedence() : int;
      
      function get activePartSet() : String;
      
      function get isMain() : Boolean;
      
      function get isDefault() : Boolean;
      
      function get assetPartDefinition() : String;
      
      function get lay() : String;
      
      function get geometryType() : String;
      
      function get isAnimation() : Boolean;
      
      function get startFromFrameZero() : Boolean;
      
      function isAnimated(param1:String) : Boolean;
      
      function getPrevents(param1:String = "") : Array;
      
      function getPreventHeadTurn(param1:String = "") : Boolean;
      
      function setOffsets(param1:String, param2:int, param3:Array) : void;
      
      function getOffsets(param1:String, param2:int) : Array;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6207 = "_-8M"
 */
