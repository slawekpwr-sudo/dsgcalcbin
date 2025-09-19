.class public Lio/rong/imlib/CustomServiceConfig;
.super Ljava/lang/Object;
.source "CustomServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;,
        Lio/rong/imlib/CustomServiceConfig$CSEvaType;,
        Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;,
        Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;,
        Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    }
.end annotation


# instance fields
.field public adminTipTime:I

.field public adminTipWord:Ljava/lang/String;

.field public announceClickUrl:Ljava/lang/String;

.field public announceMsg:Ljava/lang/String;

.field public companyIcon:Ljava/lang/String;

.field public companyName:Ljava/lang/String;

.field public evaEntryPoint:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

.field public evaluateType:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

.field public humanEvaluateList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/message/CSHumanEvaluateItem;",
            ">;"
        }
    .end annotation
.end field

.field public isBlack:Z

.field public isDisableLocation:Z

.field public isReportResolveStatus:Z

.field public leaveMessageConfigType:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

.field public leaveMessageNativeInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSLMessageItem;",
            ">;"
        }
    .end annotation
.end field

.field public msg:Ljava/lang/String;

.field public quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

.field public robotSessionNoEva:Z

.field public uri:Landroid/net/Uri;

.field public userTipTime:I

.field public userTipWord:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
