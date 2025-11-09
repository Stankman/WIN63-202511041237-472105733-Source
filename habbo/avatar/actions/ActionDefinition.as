package com.sulake.habbo.avatar.actions
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.utils.Dictionary;
   
   public class ActionDefinition implements _SafeCls_6207
   {
      
      private var _SafeStr_2485:String;
      
      private var _SafeStr_2288:String;
      
      private var _SafeStr_8929:int;
      
      private var _SafeStr_8708:String;
      
      private var _SafeStr_8215:String;
      
      private var _SafeStr_9040:String;
      
      private var _SafeStr_7212:String;
      
      private var _isMain:Boolean = false;
      
      private var _isDefault:Boolean = false;
      
      private var _SafeStr_9047:Boolean = false;
      
      private var _SafeStr_8922:Boolean = false;
      
      private var _SafeStr_8025:Array = [];
      
      private var _SafeStr_8442:Boolean;
      
      private var _SafeStr_7315:_SafeCls_58;
      
      private var _SafeStr_6573:Dictionary = new Dictionary();
      
      private var _params:Dictionary = new Dictionary();
      
      private var _SafeStr_8865:String = "";
      
      public function ActionDefinition(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            createFromXml(param1);
         }
      }
      
      private function createFromXml(param1:XML) : void
      {
         _SafeStr_2485 = String(param1.@id);
         _SafeStr_2288 = String(param1.@state);
         _SafeStr_8929 = parseInt(param1.@precedence);
         _SafeStr_8708 = String(param1.@activepartset);
         _SafeStr_8215 = String(param1.@assetpartdefinition);
         _SafeStr_9040 = String(param1.@lay);
         _SafeStr_7212 = String(param1.@geometrytype);
         _isMain = Boolean(parseInt(param1.@main));
         _isDefault = Boolean(parseInt(param1.@isdefault));
         _SafeStr_9047 = Boolean(parseInt(param1.@animation));
         _SafeStr_8922 = param1.@startfromframezero == "true";
         _SafeStr_8442 = param1.@preventheadturn == "true";
         var _loc3_:String = String(param1.@prevents);
         if(_loc3_ != "")
         {
            _SafeStr_8025 = _loc3_.split(",");
         }
         for each(var _loc2_ in param1.param)
         {
            var _loc6_:String = String(_loc2_.@id);
            var _loc7_:String = String(_loc2_.@value);
            _params[null] = null;
         }
         for each(var _loc5_ in param1.type)
         {
            var _loc4_:String = String(_loc5_.@id);
            _SafeStr_6573[null] = new ActionType(_loc5_);
         }
      }
      
      public function setOffsets(param1:String, param2:int, param3:Array) : void
      {
         if(_SafeStr_7315 == null)
         {
            _SafeStr_7315 = new _SafeCls_58();
         }
         if(_SafeStr_7315.getValue(param1) == null)
         {
            _SafeStr_7315.add(param1,new _SafeCls_58());
         }
         var _loc4_:_SafeCls_58 = _SafeStr_7315.getValue(param1);
         _loc4_.add(param2,param3);
      }
      
      public function getOffsets(param1:String, param2:int) : Array
      {
         if(_SafeStr_7315 == null)
         {
            return null;
         }
         var _loc3_:_SafeCls_58 = _SafeStr_7315.getValue(param1) as _SafeCls_58;
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.getValue(param2) as Array;
      }
      
      public function getParameterValue(param1:String) : String
      {
         if(param1 == "")
         {
            return "";
         }
         var _loc2_:String = _params[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_8865;
         }
         return _loc2_;
      }
      
      private function getTypePrevents(param1:String) : Array
      {
         if(param1 == "")
         {
            return [];
         }
         var _loc2_:ActionType = _SafeStr_6573[param1];
         if(_loc2_ != null)
         {
            return _loc2_.prevents;
         }
         return [];
      }
      
      public function toString() : String
      {
         return "[ActionDefinition]\nid:           " + id + "\n" + "state:        " + state + "\n" + "main:         " + isMain + "\n" + "default:      " + isDefault + "\n" + "geometry:     " + state + "\n" + "precedence:   " + precedence + "\n" + "activepartset:" + activePartSet + "\n" + "activepartdef:" + assetPartDefinition + "";
      }
      
      public function get id() : String
      {
         return _SafeStr_2485;
      }
      
      public function get state() : String
      {
         return _SafeStr_2288;
      }
      
      public function get precedence() : int
      {
         return _SafeStr_8929;
      }
      
      public function get activePartSet() : String
      {
         return _SafeStr_8708;
      }
      
      public function get isMain() : Boolean
      {
         return _isMain;
      }
      
      public function get isDefault() : Boolean
      {
         return _isDefault;
      }
      
      public function get assetPartDefinition() : String
      {
         return _SafeStr_8215;
      }
      
      public function get lay() : String
      {
         return _SafeStr_9040;
      }
      
      public function get geometryType() : String
      {
         return _SafeStr_7212;
      }
      
      public function get isAnimation() : Boolean
      {
         return _SafeStr_9047;
      }
      
      public function getPrevents(param1:String = "") : Array
      {
         return _SafeStr_8025.concat(getTypePrevents(param1));
      }
      
      public function getPreventHeadTurn(param1:String = "") : Boolean
      {
         if(param1 == "")
         {
            return _SafeStr_8442;
         }
         var _loc2_:ActionType = _SafeStr_6573[param1];
         if(_loc2_ != null)
         {
            return _loc2_.preventHeadTurn;
         }
         return _SafeStr_8442;
      }
      
      public function isAnimated(param1:String) : Boolean
      {
         if(param1 == "")
         {
            return true;
         }
         var _loc2_:ActionType = _SafeStr_6573[param1];
         if(_loc2_ != null)
         {
            return _loc2_.isAnimated;
         }
         return true;
      }
      
      public function get startFromFrameZero() : Boolean
      {
         return _SafeStr_8922;
      }
      
      public function get params() : Dictionary
      {
         return _params;
      }
      
      public function setGeometryType(param1:String) : void
      {
         _SafeStr_7212 = param1;
      }
      
      public function setState(param1:String) : void
      {
         _SafeStr_2288 = param1;
      }
      
      public function setAssetPartDefinition(param1:String) : void
      {
         _SafeStr_8215 = param1;
      }
      
      public function copy() : ActionDefinition
      {
         var _loc1_:ActionDefinition = new ActionDefinition();
         _loc1_._SafeStr_2485 = _SafeStr_2485;
         _loc1_._SafeStr_2288 = _SafeStr_2288;
         _loc1_._SafeStr_8929 = _SafeStr_8929;
         _loc1_._SafeStr_8708 = _SafeStr_8708;
         _loc1_._SafeStr_8215 = _SafeStr_8215;
         _loc1_._SafeStr_9040 = _SafeStr_9040;
         _loc1_._SafeStr_7212 = _SafeStr_7212;
         _loc1_._isMain = _isMain;
         _loc1_._isDefault = _isDefault;
         _loc1_._SafeStr_9047 = _SafeStr_9047;
         _loc1_._SafeStr_8922 = _SafeStr_8922;
         _loc1_._SafeStr_8025 = _SafeStr_8025;
         _loc1_._SafeStr_8442 = _SafeStr_8442;
         _loc1_._SafeStr_7315 = _SafeStr_7315;
         _loc1_._SafeStr_6573 = _SafeStr_6573;
         _loc1_._params = _params;
         _loc1_._SafeStr_8865 = _SafeStr_8865;
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6573 = "_-u1"
 * @identifier _SafeStr_7212 = "_-c1M"
 * @identifier _SafeStr_7315 = "_-227"
 * @identifier _SafeStr_8025 = "_-21W"
 * @identifier _SafeStr_8215 = "_-u12"
 * @identifier _SafeStr_8442 = "_-g1m"
 * @identifier _SafeStr_8708 = "_-K1u"
 * @identifier _SafeStr_8865 = "_-i1D"
 * @identifier _SafeStr_8922 = "_-R1U"
 * @identifier _SafeStr_8929 = "_-Z1n"
 * @identifier _SafeStr_9040 = "_-BE"
 * @identifier _SafeStr_9047 = "_-e1P"
 */
