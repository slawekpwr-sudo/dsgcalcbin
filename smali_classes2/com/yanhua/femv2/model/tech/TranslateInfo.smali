.class public Lcom/yanhua/femv2/model/tech/TranslateInfo;
.super Ljava/lang/Object;
.source "TranslateInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field icon:Ljava/lang/String;

.field isCheck:Z

.field nickName:Ljava/lang/String;

.field uid:Ljava/lang/String;

.field userName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->uid:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->icon:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->userName:Ljava/lang/String;

    .line 25
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->nickName:Ljava/lang/String;

    .line 26
    iput-boolean p5, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck:Z

    return-void
.end method


# virtual methods
.method public getIcon()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->icon:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->uid:Ljava/lang/String;

    return-object v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->userName:Ljava/lang/String;

    return-object v0
.end method

.method public isCheck()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck:Z

    return v0
.end method

.method public setCheck(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->isCheck:Z

    return-void
.end method

.method public setIcon(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->icon:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setUid(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->uid:Ljava/lang/String;

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TranslateInfo;->userName:Ljava/lang/String;

    return-void
.end method
