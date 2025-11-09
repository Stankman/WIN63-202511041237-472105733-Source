package com.sulake.habbo.roomevents.wired_setup
{
   import _SafePkg_162._SafeCls_766;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public interface _SafeCls_6035
   {
      
      function stuffAdded(param1:int) : void;
      
      function stuffSelected(param1:int) : void;
      
      function stuffRemoved(param1:int) : void;
      
      function getStuffIds() : Array;
      
      function getStuffIds2() : Array;
      
      function clearStuffPicks() : void;
      
      function resetToDefault() : void;
      
      function createClipboardCopy() : void;
      
      function pasteFromClipboard() : void;
      
      function hasCurrentElementInClipboard() : Boolean;
      
      function set activeFurniPicks(param1:int) : void;
      
      function get activeFurniPicks() : int;
      
      function setMergedSourceType(param1:int, param2:int) : void;
      
      function updateSourceContainer(param1:int, param2:int) : void;
      
      function get hidePickFurniInstructions() : Boolean;
      
      function close() : void;
      
      function prepareForUpdate(param1:_SafeCls_1978) : void;
      
      function get isUsingAdvancedSettings() : Boolean;
      
      function get wiredStyle() : WiredStyle;
      
      function get presetManager() : PresetManager;
      
      function onSaveFailure() : void;
      
      function onSaveSuccess() : void;
      
      function update(param1:int = 0, param2:int = -1) : void;
      
      function onGuildMemberships(param1:_SafeCls_766) : void;
      
      function clearCache() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_6035 = "_-I22"
 * @identifier _SafePkg_162 = "_-529"
 */
