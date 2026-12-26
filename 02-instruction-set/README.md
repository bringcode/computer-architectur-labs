# Dot Product Optimization on MIPS

## 1. Objective (실험 목적)

벡터 내적 연산이 MIPS ISA에서 어떻게 실행되는지 분석하고, 이를 최적화할 수 있는 기법들을 적용하며 개선된 사항을 비교 분석한다.



## 2. 이 장에서 배운 것

- MIPS ISA (add, sw, lw, jal 등)
- C코드를 MIPS ISA로 변환하는 법
- 명령어와 데이터의 컴퓨터 내부 표현 방식
- 주소지정방식
- 컴파일러/어셈블러/링커/로더 동작 방식


## 3. 실험 방법

기본적인 dot-product 연산을 MIPS로 변경하고, 최적화된 C코드와 MIPS 코드를 비교하여 명령어 개수 측면에서 어느 정도의 성능 개선이 일어났는지 확인한다.