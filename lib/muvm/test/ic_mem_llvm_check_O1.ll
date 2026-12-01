; ModuleID = 'ic_mem_llvm_check.c'
source_filename = "ic_mem_llvm_check.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind sspstrong memory(none) uwtable
define dso_local i32 @main() local_unnamed_addr #0 {
  %1 = alloca [12 x i64], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #2
  br label %2

2:                                                ; preds = %0, %5
  %3 = phi i64 [ 0, %0 ], [ %6, %5 ]
  %4 = shl nuw nsw i64 %3, 2
  br label %8

5:                                                ; preds = %8
  %6 = add nuw nsw i64 %3, 1
  %7 = icmp eq i64 %6, 3
  br i1 %7, label %16, label %2, !llvm.loop !9

8:                                                ; preds = %2, %8
  %9 = phi i64 [ 0, %2 ], [ %12, %8 ]
  %10 = add nuw nsw i64 %9, %4
  %11 = getelementptr inbounds nuw [8 x i8], ptr %1, i64 %10
  store i64 %10, ptr %11, align 8, !tbaa !12
  %12 = add nuw nsw i64 %9, 1
  %13 = icmp eq i64 %12, 4
  br i1 %13, label %5, label %8, !llvm.loop !14

14:                                               ; preds = %16
  %15 = trunc i64 %21 to i32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #2
  ret i32 %15

16:                                               ; preds = %5, %16
  %17 = phi i64 [ %22, %16 ], [ 0, %5 ]
  %18 = phi i64 [ %21, %16 ], [ 0, %5 ]
  %19 = getelementptr inbounds nuw [8 x i8], ptr %1, i64 %17
  %20 = load i64, ptr %19, align 8, !tbaa !12
  %21 = add nsw i64 %20, %18
  %22 = add nuw nsw i64 %17, 1
  %23 = icmp eq i64 %22, 12
  br i1 %23, label %14, label %16, !llvm.loop !15
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

attributes #0 = { nofree norecurse nosync nounwind sspstrong memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}
!llvm.errno.tbaa = !{!4}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{!"clang version 23.1.3"}
!4 = !{!5, !6, i64 0}
!5 = !{!"__libc_errno", !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10, !11}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.unroll.disable"}
!12 = !{!13, !13, i64 0}
!13 = !{!"long long", !7, i64 0}
!14 = distinct !{!14, !10, !11}
!15 = distinct !{!15, !10, !11}
