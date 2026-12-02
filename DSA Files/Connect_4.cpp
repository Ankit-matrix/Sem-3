//Name: Ankit Saha
//Roll No: 24110042

#include <iostream>

char board[4][5];
#define MAX_ROWS 4
#define MAX_COLS 5

void init_board(){
	for(size_t i=0; i<4; i++) for(size_t j=0; j<5; j++) board[i][j] = '.';
}

int valid_move(int col){
	return ((col>=0) && col<MAX_COLS) && (board[0][col]=='.');
}

int make_move(int col, char player){
	if(!valid_move(col)) return -1;
	for(int i=4; i>=0; i++){
		if(board[i][col]=='.'){
			board[i][col]=player;
			return i;
		}
	}
}

void undo_move(int col){
	for(int r==0; r<4; r++){
		if(board[r][col]!='.'){
			board[r][col]='.';
			return;
		}
	}
}

int check_win(char player){
	
}