package com.sulake.habbo.window.utils
{
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window._SafeCls_6018;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6080;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class ModalDialog implements IModalDialog
   {
      
      private static const MODAL_DIALOG_LAYER:int = 3;
      
      private static var _SafeStr_6782:Stage = null;
      
      private static var _windowManager:HabboWindowManagerComponent;
      
      private static var _container:_SafeCls_5986;
      
      private static var _SafeStr_8130:int;
      
      private static const COLOR_TRANSFORM:ColorTransform = new ColorTransform(0.25,0.25,0.25);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6901:_SafeCls_5959;
      
      private var _background:_SafeCls_6139;
      
      public function ModalDialog(param1:HabboWindowManagerComponent, param2:XML)
      {
         super();
         initialiseStaticMembers(param1);
         _background = modalContext.create("","",21,0,1,new Rectangle(0,0,1,1),null,_container,0) as _SafeCls_6139;
         _SafeStr_6901 = _windowManager.buildFromXML(param2,3);
         _container.addChild(_SafeStr_6901);
         _SafeStr_6901.center();
         _container.visible = true;
         refresh();
      }
      
      private static function initialiseStaticMembers(param1:HabboWindowManagerComponent) : void
      {
         if(_SafeStr_6782 == null)
         {
            _windowManager = param1;
            _SafeStr_6782 = _windowManager.context.displayObjectContainer.stage;
            _container = modalContext.create("","",4,0,0,new Rectangle(0,0,1,1),null,null,0) as _SafeCls_5986;
            _SafeStr_6782.addEventListener("resize",onResize);
            _SafeStr_6782.addEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private static function get modalContext() : _SafeCls_6018
      {
         return _windowManager.getWindowContext(3);
      }
      
      private static function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_6080 = null;
         var _loc9_:_SafeCls_5959 = null;
         if(_container == null)
         {
            return;
         }
         var _loc8_:* = _container.numChildren == 0;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = _windowManager.getWindowContext(_loc4_).getDesktopWindow();
            _loc2_.visible = _loc8_;
            if(_loc8_)
            {
               for each(_loc9_ in _loc2_.iterator)
               {
                  _loc9_.invalidate();
               }
            }
            _loc4_++;
         }
         if(_loc8_)
         {
            return;
         }
         var _loc5_:Rectangle = new Rectangle(0,0,Math.max(1,_SafeStr_6782.stageWidth),Math.max(1,_SafeStr_6782.stageHeight));
         _container.rectangle = _loc5_;
         _loc4_ = 0;
         while(_loc4_ < _container.numChildren)
         {
            _loc9_ = _container.getChildAt(_loc4_);
            if(_loc4_ % 2 == 0)
            {
               _loc9_.rectangle = _loc5_;
               _SafeCls_6139(_loc9_).bitmap = null;
            }
            else
            {
               _loc9_.center();
            }
            _loc4_++;
         }
         var _loc1_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,false,0);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            var _loc3_:_SafeCls_6018 = _windowManager.getWindowContext(_loc4_);
            _loc4_++;
         }
         _loc1_.colorTransform(_loc1_.rect,COLOR_TRANSFORM);
         _loc4_ = 0;
         while(_loc4_ < _container.numChildren)
         {
            _loc9_ = _container.getChildAt(_loc4_);
            if(_loc4_ % 2 == 0)
            {
               var _loc6_:_SafeCls_6139 = _loc9_ as _SafeCls_6139;
               if(_loc4_ >= 2)
               {
                  null.bitmap = _loc1_.clone();
                  _loc1_ = null.bitmap;
                  var _loc7_:_SafeCls_5959 = _container.getChildAt(_loc4_ - 1);
                  _loc1_.draw(WindowController(null).getGraphicContext(true),new Matrix(1,0,0,1,null.x,null.y),COLOR_TRANSFORM);
               }
               else
               {
                  null.bitmap = _loc1_;
               }
            }
            _loc9_.visible = _loc4_ >= _container.numChildren - 2;
            _loc9_.invalidate();
            _loc4_++;
         }
      }
      
      private static function onResize(param1:Event) : void
      {
         if(_container == null || _container.numChildren <= 0)
         {
            return;
         }
         _SafeStr_8130 = 2;
         _container.getChildAt(_container.numChildren - 1).center();
      }
      
      private static function onEnterFrame(param1:Event) : void
      {
         if(_container == null || _container.numChildren <= 0)
         {
            return;
         }
         if(_SafeStr_8130 > 0)
         {
            _SafeStr_8130 = _SafeStr_8130 - 1;
            if(_SafeStr_8130 == 0)
            {
               refresh();
            }
         }
      }
      
      public function get rootWindow() : _SafeCls_5959
      {
         return _SafeStr_6901;
      }
      
      public function get background() : _SafeCls_6139
      {
         return _background;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_background != null)
            {
               _background.dispose();
               _background = null;
            }
            if(_SafeStr_6901 != null)
            {
               _SafeStr_6901.dispose();
               _SafeStr_6901 = null;
            }
            refresh();
            if(_container != null && _container.numChildren == 0)
            {
               _container.visible = false;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6018 = "_-kc"
 * @identifier _SafeCls_6080 = "_-jE"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6782 = "_-S1w"
 * @identifier _SafeStr_6901 = "_-dC"
 * @identifier _SafeStr_8130 = "_-F2x"
 */
