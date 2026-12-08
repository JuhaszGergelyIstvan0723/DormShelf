; (function (window, angular) {
  angular.module("myApp", []).controller("loginController", [
    '$scope',
    '$state',
    '$http',
    '$interval',
    'auth',
    function ($scope, $state, $http, $interval, auth) {
      console.log("Login controller run..");
      $scope.model = {
        email: "",
        password: ""
      };
      $scope.showPassword = false;
      $scope.status="";
      $scope.loading = false;

      $scope.clean = () => {
        $scope.model = {
          email: "",
          password: ""
        };
        $scope.showPassword = false;
      }

      $scope.login=()=>{
        $scope.loading=true
        $http.post("./php/login.php",$scope.model)
        .then(function(response){
          if(!response.data.error){
            auth.set(response.data.data)
            localStorage.setItem("remMe",$scope.remMe)
            $state.go("home");
          }else{
            $scope.status=response.data.error;
            
            $scope.$applyAsync();
          }
        })
      }
    }
  ])
})(window, angular);