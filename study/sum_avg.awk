{ sum += $2; c++ }
END {
  if (c) {
    print "sum=", sum;
    print "avg=", sum/c;
  } else {
    print "sum= 0\navg= 0";
  }
}

