package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   
   public class VariableNodeListView implements _SafeCls_47
   {
      
      private static var MAX_HEIGHT:int = 300;
      
      private static var SCROLLBAR_WIDTH:int = 9;
      
      private var _window:_SafeCls_6057;
      
      private var _picker:NewVariablePicker;
      
      private var _SafeStr_7666:Vector.<VariableNodeView>;
      
      private var _SafeStr_7559:VariableNodeView;
      
      private var _disposed:Boolean;
      
      public function VariableNodeListView(param1:NewVariablePicker, param2:Vector.<VariableNode>, param3:int, param4:Boolean = false)
      {
         super();
         _picker = param1;
         _window = param1.expandedView.overviewTemplate.clone() as _SafeCls_6057;
         if(!param4)
         {
            _window.style = 12;
         }
         _SafeStr_7666 = new Vector.<VariableNodeView>();
         _window.width = param3;
         if(param2 != null && param2.length > 0)
         {
            var _loc8_:int = 0;
            while(0 < param2.length)
            {
               var _loc5_:VariableNode = param2[0];
               var _loc7_:VariableNodeView = new VariableNodeView(null,_picker,this,0);
               nodesList.addListItem(null.window);
               _SafeStr_7666.push(null);
               _loc8_ = 0 + 1;
            }
            var _loc6_:int = _SafeStr_7666[0].window.height * param2.length;
            nodesList.height = Math.min(0,MAX_HEIGHT);
            var _loc9_:int = param3 - scrollbarWidth;
            if(!param4)
            {
               _loc9_ = 0 - 3;
            }
            for each(_loc7_ in _SafeStr_7666)
            {
               _loc7_.window.width = 0;
               if(!param4)
               {
                  null.window.x = 1;
               }
            }
         }
         else
         {
            nodesList.height = 10;
         }
      }
      
      public function get scrollbarWidth() : int
      {
         return nodesList.isScrollBarVisible ? SCROLLBAR_WIDTH : 0;
      }
      
      public function setHover(param1:VariableNodeView) : void
      {
         if(param1 == _SafeStr_7559)
         {
            return;
         }
         if(_SafeStr_7559 != null)
         {
            _SafeStr_7559.hover = false;
            _SafeStr_7559 = null;
         }
         if(param1 != null)
         {
            _SafeStr_7559 = param1;
            param1.hover = true;
         }
      }
      
      public function get childNodes() : Vector.<VariableNodeView>
      {
         return _SafeStr_7666;
      }
      
      public function get window() : _SafeCls_6057
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_7666)
         {
            _loc1_.dispose();
         }
         nodesList.removeListItems();
         _SafeStr_7666 = null;
         _picker = null;
         _window.dispose();
         _window = null;
         _SafeStr_7559 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get nodesList() : IScrollableListWindow
      {
         return _window.findChildByName("nodes_list") as IScrollableListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_7559 = "_-Hp"
 * @identifier _SafeStr_7666 = "_-E16"
 */
