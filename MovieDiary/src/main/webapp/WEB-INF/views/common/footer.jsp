<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
    html, body{
        width:100%;
        max-width:100%;
        overflow-x:hidden;
    }

    .footer-wrap {
        width: 100%;
        background-color: #454545; 
        color:#bbb;        
        padding: 20px 0;       
        margin-top: 40px;       
        font-size: 15px; 
        font-family: 'Noto Sans KR', sans-serif;
        box-sizing: border-box;
    }

    .footer-inner {
        width: 90%;
        margin: 0 auto; 
        box-sizing: border-box;
    }

    .footer-links {
        border-bottom: 1px solid #555;
        padding-bottom: 15px;
        margin-bottom: 20px;
        display: flex;
        flex-wrap: wrap;
        gap: 12px 16px;
    }

    .footer-links a {
        color: #ddd;       
        text-decoration: none;
        font-weight: bold;
        margin-right: 0; 
        transition: color 0.2s;
        white-space: nowrap;
    }

    .footer-links a:hover {
        color: #fff;
    }

    .footer-info {
        display: flex;
        flex-direction: column;
        gap: 5px; 
    }

    .footer-brand {
        font-size: 18px;
        font-weight: 700;
        color: #eee;
        margin-bottom: 5px;
    }

    .footer-desc {
        color: #777;
        margin-bottom: 10px;
        line-height: 1.4;
        word-break: keep-all;
    }

    .footer-copyright {
        font-size: 12px;
        color: #666;
        line-height: 1.6;
        word-break: keep-all;
    }

    @media (max-width: 768px){
        .footer-wrap{
            padding: 18px 0;
            font-size: 14px;
            margin-top: 24px;
        }

        .footer-inner{
            width: 92%;
        }

        .footer-brand{
            font-size: 16px;
        }

        .footer-desc{
            font-size: 13px;
        }

        .footer-copyright{
            font-size: 11px;
        }
    }
</style>
</head>

<div class="footer-wrap">
    <div class="footer-inner">
    
        <div class="footer-links">
            <a href="#">이용약관</a>
            <a href="#">개인정보취급방침</a>
            <a href="#">공지사항</a>
        </div>
        
        <div class="footer-info">
            <div class="footer-brand">Movie Diary</div>
            
            <div class="footer-desc">여러분의 영화 같은 일상을 기록하고 공유하세요.</div>
            
            <div class="footer-copyright">
                영화정보제공 : TMDB <br>
                영화 포스터 및 스틸컷의 저작권은 각 제작사에 있습니다. <br>
                Copyright © 2025 Movie Diary All Right Reserved
            </div>
        </div>

    </div>
</div>