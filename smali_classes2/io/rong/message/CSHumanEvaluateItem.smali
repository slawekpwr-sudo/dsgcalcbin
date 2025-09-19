.class public Lio/rong/message/CSHumanEvaluateItem;
.super Ljava/lang/Object;
.source "CSHumanEvaluateItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/CSHumanEvaluateItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private description:Ljava/lang/String;

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    new-instance v0, Lio/rong/message/CSHumanEvaluateItem$1;

    invoke-direct {v0}, Lio/rong/message/CSHumanEvaluateItem$1;-><init>()V

    sput-object v0, Lio/rong/message/CSHumanEvaluateItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    .line 18
    iput p1, p0, Lio/rong/message/CSHumanEvaluateItem;->value:I

    .line 19
    iput-object p2, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    .line 23
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHumanEvaluateItem;->value:I

    .line 24
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 32
    iget v0, p0, Lio/rong/message/CSHumanEvaluateItem;->value:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 61
    iget p2, p0, Lio/rong/message/CSHumanEvaluateItem;->value:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 62
    iget-object p2, p0, Lio/rong/message/CSHumanEvaluateItem;->description:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
