package com.monorepo.shared

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform
