.class public Lcom/yanhua/femv2/model/tech/ContactInfo;
.super Ljava/lang/Object;
.source "ContactInfo.java"


# static fields
.field public static final TYPE_GROUP:I = 0x1

.field public static final TYPE_USER:I


# instance fields
.field private account:Ljava/lang/String;

.field private avatarUri:Ljava/lang/String;

.field private count:I

.field private firstChar:C

.field private id:I

.field private name:Ljava/lang/String;

.field private showTitle:Z

.field private type:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->id:I

    .line 17
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->name:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->avatarUri:Ljava/lang/String;

    .line 19
    iput p4, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->type:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->id:I

    .line 23
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->name:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->avatarUri:Ljava/lang/String;

    .line 25
    iput p4, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->type:I

    .line 26
    iput p5, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->count:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->id:I

    .line 30
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->name:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->avatarUri:Ljava/lang/String;

    .line 32
    iput p4, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->type:I

    .line 33
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->account:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->account:Ljava/lang/String;

    return-object v0
.end method

.method public getAvatarUri()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->avatarUri:Ljava/lang/String;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->count:I

    return v0
.end method

.method public getFirstChar()C
    .locals 1

    .line 85
    iget-char v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->firstChar:C

    return v0
.end method

.method public getId()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->id:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->type:I

    return v0
.end method

.method public isShowTitle()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->showTitle:Z

    return v0
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->account:Ljava/lang/String;

    return-void
.end method

.method public setAvatarUri(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->avatarUri:Ljava/lang/String;

    return-void
.end method

.method public setCount(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->count:I

    return-void
.end method

.method public setFirstChar(C)V
    .locals 0

    .line 89
    iput-char p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->firstChar:C

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->id:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setShowTitle(Z)V
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->showTitle:Z

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/yanhua/femv2/model/tech/ContactInfo;->type:I

    return-void
.end method
