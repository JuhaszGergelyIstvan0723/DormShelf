; (function (window, angular) {
  angular.module("myApp", []).controller("registrationController", [
    '$scope',
    '$http',
    '$interval',
    '$state',
    function ($scope, $http, $interval, $state) {
      console.log("Registration controller run..");
      $scope.response = { data: { data: {} } };
      $scope.model = {
        name: '',
        email: '',
        password: ''
      }
      $scope.password2 = '';
      $scope.status = "";
      $scope.loading = false;

      $scope.clean = () => {
        $scope.model = {
          name: '',
          email: '',
          password: ''
        }
        $scope.password2 = '';
        $scope.status = "";
      }
      $scope.registration = () => {
        $scope.loading = true;
        $http.post('./php/registration.php', $scope.model)
          .then(function (response) {
            $scope.clean();
            if (!response.data.error) {
              $scope.counter = 5;
              $scope.loading = false
              // Coundown
              $scope.timer = $interval(function () {
                $scope.counter--;
                $scope.status = `${response.data.data} Átirányítás a bejelenktekéshez...${$scope.counter}ms`;
                $scope.$applyAsync();

                if ($scope.counter <= 0) {
                  $interval.cancel($scope.timer);
                  $state.go("bejelentkezes");
                }
              }, 1000);
              $scope.$on('$destroy', function () {
                $interval.cancel($scope.timer);
              });

            } else {
              $scope.loading = false
              $scope.status=response.data.error
              $scope.$applyAsync();
            }
          })
      }

    }
  ])
})(window, angular);