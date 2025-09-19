.class public Lcom/yanhua/femv2/model/tech/GroupInfo;
.super Lcom/yanhua/femv2/model/tech/SimpleObject;
.source "GroupInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/GroupInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private addState:I

.field private memberCount:I

.field private ownerId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 91
    new-instance v0, Lcom/yanhua/femv2/model/tech/GroupInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/GroupInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p2, p3, p4}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 7
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 p2, -0x1

    .line 8
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 58
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 50
    invoke-direct {p0, p2, p3, p4}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 7
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 p2, -0x1

    .line 8
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 51
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 52
    iput p5, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    .line 53
    iput p6, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 7
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 p1, -0x1

    .line 8
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 7
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 p1, -0x1

    .line 8
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 66
    iput p4, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 77
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(Landroid/os/Parcel;)V

    const/4 v0, 0x0

    .line 7
    iput v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 v0, -0x1

    .line 8
    iput v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;III)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 7
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    const/4 p1, -0x1

    .line 8
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    .line 9
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 71
    iput p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    .line 72
    iput p3, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    .line 73
    iput p4, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    return-void
.end method


# virtual methods
.method public getAddState()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    return v0
.end method

.method public getGroupId()I
    .locals 1

    .line 13
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getId()I

    move-result v0

    return v0
.end method

.method public getGroupName()Ljava/lang/String;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMemberCount()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    return v0
.end method

.method public getOwnerId()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    return v0
.end method

.method public setAddState(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    return-void
.end method

.method public setGroupId(I)V
    .locals 0

    .line 16
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->setId(I)V

    return-void
.end method

.method public setGroupName(Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/GroupInfo;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setMemberCount(I)V
    .locals 0

    .line 30
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    return-void
.end method

.method public setOwnerId(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 85
    invoke-super {p0, p1, p2}, Lcom/yanhua/femv2/model/tech/SimpleObject;->writeToParcel(Landroid/os/Parcel;I)V

    .line 86
    iget p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->ownerId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    iget p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->memberCount:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfo;->addState:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
