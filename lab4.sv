module freq_cnt;
	int arr[] = '{3,3,4,5,6,3,5,4,6,8,7,6,4,3,5,6};
	int cnt_arr [16];
	int cnt;

	initial begin 
		for (int i = 0; i < $size(arr); i++) begin
			if (cnt_arr[i]) 
				continue;
			cnt = 1;
			for (int j = i+1; j < $size(arr); j++) begin
				if (arr[i] == arr[j]) begin 
					cnt++;
					cnt_arr[j] = 1;
				end
			end
			$display ("number %d appeared %0d times", arr[i], cnt);
		end
	end
endmodule 
