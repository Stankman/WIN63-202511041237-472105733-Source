package com.sulake.habbo.window.utils.floorplaneditor
{
   import _SafePkg_731._SafeCls_1134;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class ImportExportDialog
   {
      
      private var _bcFloorPlanEditor:BCFloorPlanEditor;
      
      private var _layout:XML;
      
      private var _window:_SafeCls_6138 = null;
      
      public function ImportExportDialog(param1:BCFloorPlanEditor, param2:XML)
      {
         super();
         _bcFloorPlanEditor = param1;
         _layout = param2;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_window == null)
         {
            _window = _SafeCls_6138(_bcFloorPlanEditor.windowManager.buildFromXML(_layout));
            _window.center();
            _window.procedure = windowProcedure;
         }
         if(param1)
         {
            _window.visible = true;
            _window.findChildByName("data").caption = _bcFloorPlanEditor.floorPlanCache.getData();
            if(_bcFloorPlanEditor.bcSecondsLeft > 0 || _bcFloorPlanEditor.windowManager.sessionDataManager.hasSecurity(4))
            {
               _window.findChildByName("save").enable();
            }
            else
            {
               _window.findChildByName("save").disable();
            }
            _window.activate();
         }
         else
         {
            _window.visible = false;
         }
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "header_button_close":
                  visible = false;
                  break;
               case "revert":
                  _window.findChildByName("data").caption = _bcFloorPlanEditor.lastReceivedFloorPlan;
                  break;
               case "save":
                  _bcFloorPlanEditor.windowManager.communication.connection.send(new _SafeCls_1134(_window.findChildByName("data").caption,_bcFloorPlanEditor.floorPlanCache.entryPoint.x,_bcFloorPlanEditor.floorPlanCache.entryPoint.y,_bcFloorPlanEditor.floorPlanCache.entryPointDir,BCFloorPlanEditor.getThicknessSettingBySelectionIndex(_bcFloorPlanEditor.wallThickness),BCFloorPlanEditor.getThicknessSettingBySelectionIndex(_bcFloorPlanEditor.floorThickness)));
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1134 = "_-W1q"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_731 = "_-D10"
 */
